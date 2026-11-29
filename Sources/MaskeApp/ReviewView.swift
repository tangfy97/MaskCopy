import SwiftUI

struct ReviewView: View {
    @EnvironmentObject private var session: Session
    @Environment(\.dynamicTypeSize) private var textSize
    @State private var addToPage: UUID?

    var body: some View {
        Group {
            if session.analyzing {
                ScrollView {
                    VStack(spacing: 28) {
                        if let image = session.previewImage {
                            Image(decorative: image, scale: 1)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .documentFrame()
                        }
                        ProgressView(session.progressTitle)
                            .font(.subheadline)
                            .foregroundStyle(Color.muted)
                    }
                    .padding(Metrics.margin)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if session.refusesOtherDocument {
                if ProAccess.canUnlock { ProRefusal { session.finish() } } else { otherDocument }
            } else {
                content
            }
        }
        .background(Color.paper.ignoresSafeArea())
        .navigationTitle("Hide details")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(session.analyzing)
        .toolbar {
            if ProAccess.canUnlock && !session.analyzing && !session.refusesOtherDocument
                && session.pages.contains(where: \.isOtherDocument) {
                ToolbarItem(placement: .principal) {
                    HStack(spacing: 6) {
                        Text("Hide details").font(.headline)
                        ProTitleBadge(isProDocument: true)
                    }
                }
            }
            if session.analyzing {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { session.finish() } }
            } else if !session.refusesOtherDocument {
                if session.lastMove != nil {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Undo move", systemImage: "arrow.uturn.backward") { withAnimation(.smooth) { session.undoMove() } }
                            .accessibilityIdentifier("mask-undo")
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    if session.pages.count == 1 {
                        Button("Add box", systemImage: "plus.rectangle.on.rectangle") { addToPage = session.pages.first?.id }
                    } else {
                        Menu {
                            ForEach(Array(session.pages.enumerated()), id: \.element.id) { index, page in
                                Button("Page \(index + 1)") { addToPage = page.id }
                            }
                        } label: { Label("Add box", systemImage: "plus.rectangle.on.rectangle") }
                    }
                }
            }
        }
    }

    private var content: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                header

                ForEach($session.pages) { $page in
                    VStack(alignment: .leading, spacing: 8) {
                        if session.pages.count > 1, let index = session.pages.firstIndex(where: { $0.id == page.id }) {
                            Text("Page \(index + 1)").font(.caption).foregroundStyle(Color.muted)
                        }
                        PageCanvas(page: $page, addToPage: $addToPage)
                    }
                }

                if session.kindsPresent.isEmpty { nothingFound }
                else {
                    VStack(spacing: 0) {
                        ForEach(session.kindsPresent, id: \.self) { kind in
                            Toggle(isOn: Binding(get: { session.isOn(kind) }, set: { session.set(kind, on: $0) })) {
                                Label(kind.title, systemImage: kind.symbol).labelStyle(.iconColumn)
                            }
                            .accessibilityIdentifier("mask-type-\(kind.rawValue)")
                            .padding(.vertical, 12)
                            if kind != session.kindsPresent.last { Divider() }
                        }
                    }
                    .padding(.horizontal, 16)
                    .contentGroup()
                }
            }
            .padding(Metrics.margin)
        }
        .floatingBar {
            ActionBar {
                Button { withAnimation(FlowMotion.navigation) { session.path.append(.share) } } label: {
                    Text("Continue").frame(maxWidth: .infinity).foregroundStyle(Color.onAccent)
                }
            }
        }
    }

    @ViewBuilder private var header: some View {
        if let other = session.otherDocument {
            Label { Text(other.title) } icon: { Image(systemName: other.symbol) }
                .font(.subheadline)
                .foregroundStyle(Color.muted)
        } else {
            identityHeader
        }
    }

    private var identityHeader: some View {
        VStack(alignment: .leading, spacing: 4) {
            Group {
                if textSize.isAccessibilitySize {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(session.kind.title)
                        if let c = session.country { Text(c.name()) }
                    }
                } else {
                    HStack(spacing: 8) {
                        Text(session.kind.title)
                        if let c = session.country { Text("·"); Text(c.name()) }
                    }
                }
            }
            .font(.subheadline)
            .foregroundStyle(Color.muted)
            if session.country == nil || session.kind == .unknown {
                Text("Not recognised. Add any missing boxes.")
                    .font(.footnote)
                    .foregroundStyle(Color.muted)
            } else if session.country?.isSupported == false {
                Label("Check all masks", systemImage: "exclamationmark.triangle")
                    .font(.footnote)
                    .foregroundStyle(Color.muted)
            }
        }
    }

    private var otherDocument: some View {
        ContentUnavailableView {
            Label("Not an identity document", systemImage: "doc.text")
        } description: {
            Text("MaskCopy works with passports, ID cards, residence permits and driving licences.")
        } actions: {
            Button("Choose another") { session.finish() }
                .primaryAction()
                .tint(.fjord)
                .foregroundStyle(Color.onAccent)
        }
        .accessibilityIdentifier("other-document")
    }

    private var nothingFound: some View {
        Label("No masks found", systemImage: "rectangle.dashed")
            .font(.subheadline)
            .foregroundStyle(Color.muted)
    }
}

/// One page with its boxes: solid where hidden, dashed where shown.
struct PageCanvas: View {
    @EnvironmentObject private var session: Session
    @Binding var page: Session.Page
    @Binding var addToPage: UUID?
    @Namespace private var editorTransition
    @State private var editing: Finding?
    @State private var creating = false
    @State private var moving: (id: UUID, quad: Quad)?
    /// A hold that has just ended is not also a tap.
    @State private var held = false

    var body: some View {
        Image(decorative: page.image, scale: 1)
            .resizable()
            .aspectRatio(contentMode: .fit)
            .overlay {
                GeometryReader { geo in
                    let size = geo.size
                    ZStack(alignment: .topLeading) {
                        Color.clear
                        ForEach($page.findings) { $f in
                            // The exact shape that will be painted: tilted text gets a tilted mask.
                            let shape = MaskShape(quad: f.shape)
                            ZStack {
                                shape.fill(f.isOn ? Color.mask : Color.fjord.opacity(0.08))
                                if !f.isOn {
                                    shape.stroke(Color.fjord, style: StrokeStyle(lineWidth: 1.5, lineJoin: .round, dash: [4, 3]))
                                }
                            }
                            .frame(width: size.width, height: size.height)
                            .contentShape(shape)
                            .onTapGesture { if !held { editing = f } }
                            // Hold, then drag: a scroll that starts on a mask must never move it.
                            .gesture(HoldToDrag { translation in
                                if moving?.id != f.id {
                                    held = true
                                    moving = (f.id, f.shape)
                                    session.lastMove = Session.MaskMove(page: page.id, before: f)
                                    UIImpactFeedbackGenerator(style: .light).impactOccurred(intensity: 0.5)
                                }
                                guard let original = moving?.quad else { return }
                                let quad = original.translated(by: CGPoint(x: translation.width / size.width,
                                                                         y: translation.height / size.height))
                                f.quad = quad
                                f.rect = quad.boundingRect
                                f.note = "adjusted"
                            } ended: {
                                if let id = moving?.id, let current = page.findings.first(where: { $0.id == id }),
                                   current.shape == session.lastMove?.before.shape { session.lastMove = nil }
                                moving = nil
                                Task { try? await Task.sleep(for: .milliseconds(350)); held = false }
                            })
                            .accessibilityLabel(Text(f.kind.title))
                            .accessibilityValue(Text(f.isOn ? "Hidden" : "Shown"))
                            .accessibilityAddTraits(.isButton)
                            .accessibilityHint("Adjust mask")
                            .accessibilityIdentifier("mask-\(f.kind.rawValue)")
                        }
                    }
                    .contentShape(Rectangle())
                    .simultaneousGesture(SpatialTapGesture().onEnded { value in
                        guard !held else { return }
                        editing = nearestMask(to: value.location, size: size)
                    })
                }
            }
            .documentFrame()
            .matchedTransitionSource(id: page.id, in: editorTransition)
            .accessibilityElement(children: .contain)
            .accessibilityIdentifier("page-canvas")
            .onChange(of: addToPage) { _, id in
                if id == page.id {
                    creating = true
                    editing = Finding(kind: .custom, rect: CGRect(x: 0.30, y: 0.38, width: 0.40, height: 0.18), note: "manual")
                }
            }
            .sheet(item: $editing, onDismiss: { creating = false; addToPage = nil }) { finding in
                MaskEditorView(image: page.image, finding: finding, save: { updated in
                    if let index = page.findings.firstIndex(where: { $0.id == updated.id }) {
                        page.findings[index] = updated
                    } else if creating { page.findings.append(updated) }
                }, remove: finding.kind == .custom && !creating ? {
                    page.findings.removeAll { $0.id == finding.id }
                } : nil)
                .navigationTransition(.zoom(sourceID: page.id, in: editorTransition))
            }
    }

    /// Small text boxes are often shorter than a fingertip. Extend selection to the
    /// nearest edge without enlarging the actual redaction or stealing nearby fields.
    private func nearestMask(to point: CGPoint, size: CGSize) -> Finding? {
        guard size.width > 0, size.height > 0 else { return nil }
        let candidates = page.findings.map { finding -> (Finding, CGFloat, CGFloat) in
            let quad = finding.shape.mapped { CGPoint(x: $0.x * size.width, y: $0.y * size.height) }
            func distance(_ a: CGPoint, _ b: CGPoint) -> CGFloat {
                let dx = b.x - a.x, dy = b.y - a.y
                let t = min(1, max(0, ((point.x - a.x) * dx + (point.y - a.y) * dy) / max(1e-8, dx * dx + dy * dy)))
                return dist(point, CGPoint(x: a.x + t * dx, y: a.y + t * dy))
            }
            let gap = quad.contains(point) ? 0 : (0..<4).map { distance(quad.points[$0], quad.points[($0 + 1) % 4]) }.min()!
            return (finding, gap, quad.area())
        }.filter { $0.1 <= 22 }
        return candidates.min {
            abs($0.1 - $1.1) > 0.5 ? $0.1 < $1.1 : $0.2 < $1.2
        }?.0
    }
}

/// UIKit's long press, so a finger that moves before the hold completes is left to the scroll view.
/// After the hold, reports how far the finger has moved.
struct HoldToDrag: UIGestureRecognizerRepresentable {
    var changed: (CGSize) -> Void
    var ended: () -> Void

    final class Coordinator { var start: CGPoint? }
    func makeCoordinator(converter: CoordinateSpaceConverter) -> Coordinator { Coordinator() }

    func makeUIGestureRecognizer(context: Context) -> UILongPressGestureRecognizer {
        let hold = UILongPressGestureRecognizer()
        hold.minimumPressDuration = 0.3
        return hold
    }

    func handleUIGestureRecognizerAction(_ recognizer: UILongPressGestureRecognizer, context: Context) {
        let point = context.converter.localLocation
        switch recognizer.state {
        case .began:
            context.coordinator.start = point
            changed(.zero)
        case .changed:
            guard let start = context.coordinator.start else { return }
            changed(CGSize(width: point.x - start.x, height: point.y - start.y))
        default:
            context.coordinator.start = nil
            ended()
        }
    }
}

/// A mask's four corners, in the page's normalized coordinates, drawn at the page's size.
struct MaskShape: Shape {
    let quad: Quad

    func path(in rect: CGRect) -> Path {
        var p = Path()
        let pts = quad.points.map { CGPoint(x: rect.minX + $0.x * rect.width, y: rect.minY + $0.y * rect.height) }
        p.addLines(pts)
        p.closeSubpath()
        return p
    }
}
