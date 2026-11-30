# Changelog

All notable changes to MaskCopy are listed here. Versions follow [Semantic Versioning](https://semver.org).

## [Unreleased]

1.1.1 (build 23, submitted for App Review on 30 Nov 2026):

- Interface review (accessibility, layout, writing, type, colour, polish, motion), all findings fixed:
  - A scroll that starts on a mask no longer moves it: masks move after a short hold, and Undo puts a moved mask back. Remove box for added boxes is in the box editor (the long-press menu is gone).
  - The editor's corner handles move apart on short boxes, so each corner can be grabbed.
  - Mask kinds line up in one icon column; every screen uses one 20 pt margin.
  - The tour's current page dot uses the accent (it was white on a pale capsule).
  - The Move watermark icon shows again; tour springs no longer bounce.
  - App Store builds: Unlock Pro fits at accessibility text sizes, the Pro card stacks instead of breaking words, and a pack that fails to export offers Try again.

- App Store builds: the Pro entry on Home is a filled "Unlock Pro" button, and the Pro sheet compares Free and Pro side by side with the purchase pinned below. If the App Store doesn't answer, the button offers Try Again instead of waiting forever (App Review could not find the purchase on 1.1.0 build 20).

United States, Canada, the United Arab Emirates, the United Kingdom, Germany, the Netherlands, Spain, France, Denmark, India, China and Australia, from field-by-field reviews of their documents.

- Canada: social insurance numbers (Luhn), Ontario health numbers with version code (Luhn), British Columbia personal health numbers (Mod 11), Quebec health insurance numbers (NAM) and Quebec driving licence numbers are recognised; the permanent resident card is supported (ID No / N° ID). French labels (N° de passeport, Numéro du permis, Numéro d'assurance maladie, NAS, UCI/IUC …) and French street addresses (RUE, BOUL., AVENUE, CHEMIN …) are found.
- United States: Medicare numbers (MBI), Florida and Illinois licence numbers, the EAD "Card#" label; health cards and services cards are read as ID cards.
- United Arab Emirates is supported (30 countries): passport, Emirates ID for citizens and residents (784 number with its Luhn digit; card number; the back's MRZ, whose first line has no filler), and driving licence (licence and traffic code numbers).
- Review of official specimens of these countries:
  - Machine-readable zones are now fully covered when text recognition splits a row in two or reads its fillers as other characters. The Chinese residence permit's MRZ is also covered when its second row has no filler.
  - Also hidden now:
    - German passport, ID card and residence permit numbers in the heading;
    - the Spanish DNI's support number;
    - UK residence document numbers ("UKF 0624163");
    - document numbers printed twice on a card;
    - the CAN on European passports;
    - "PASS(ERSATZ)", "PERSON ID" and "N° de référence" values;
    - the issue number after a UK licence number;
    - the town and postcode lines below a street.
  - A number printed in the MRZ is found elsewhere on the page despite O/0 and I/1 confusion.
  - Employer-number exceptions no longer apply on identity documents.
- A document number read from the MRZ with a character missing no longer leaves the start of the printed number visible: a match inside a longer code covers the whole code.
- The Save button on the copy screen shows its text again (it was white on light glass).
- The Documents page (the info button) reads top to bottom: what is hidden automatically (the same items, order and symbols as the switches on the Hide screen), then the four document types with the sides to capture and how many countries each covers, then all countries.
- The free app copies official identity documents only. A payslip, bank statement, bill or tax letter is refused ("Not an identity document"); those are for MaskCopy Pro. Only clear evidence counts, so a badly read identity document is never refused. The engine still finds every mask on them.
- MaskCopy Pro is easy to find in the App Store build: a capsule at the bottom of Home (payslip, bank statement and bill, with a lock that becomes a seal once bought), a Pro section on the Documents page, and a last tour page. A refused payslip shows a small payslip being masked and the purchase in place; Restore Purchases sits beside it.
- Bank accounts and payment cards (IBAN, card numbers, sort codes, account numbers) are their own kind, "Account number". Payslips, bank statements and bills are named on the Hide screen instead of "Not recognised".
- The tour is shown once more after this update. It now uses current official specimens (United States passport 2021, Norwegian passport 2026, Chinese passport 2018, California driver licence, Dutch passport 2021), shown flat and unaltered with level rectangular masks; Pro's page comes second.
- The Documents page is in three levels: MaskCopy Pro on top, the four identity documents as tiles, then the countries. What each document has hidden is on its own page.
- Bank statements: transaction rows (payee, reference, amount, balance) are hidden as "Transactions", while income rows (salary, wages, pension) and the closing balance stay readable. A payee's street inside a transaction is no longer taken for the holder's address.
- Several flattened copies can be written as one PDF, one page each. Exported files are called "Copy for …" instead of "ID copy for …".
- MaskCopy Pro adds packs (several documents, one PDF, with a Renting/Job/Visa checklist), up to 12 pages per document, and an on-device list of shared copies with Face ID and deletion reminders.
- IBANs are recognised on any document (ISO 7064 MOD 97-10 and the country's length).
- United Kingdom and Germany, for payslips and letters: National Insurance numbers, NHS numbers (Mod 11), the German Steuer-ID (MOD 11,10), Rentenversicherungsnummer and Krankenversichertennummer, each with its check; labels for UTR, share codes, sort codes and account numbers, V-nummer, BSN/sofinr., polis- and rekeningnummer.
- German and Dutch street addresses (Musterstraße 12a, Dorpsstraat 10A) and Dutch postcodes (1234 AB) are found without a label. Street addresses were never looked for when the country was unknown; fixed.
- Company registration numbers, tax codes and tax classes (KvK, Tax Code, Steuerklasse …) stay visible. Malta ID and New Zealand licence numbers, which have no check digit, are looked for only on documents from those countries (a UK tax code "1257L" was masked as a Maltese number).
- Spain, France and Denmark, for payslips and letters: the Spanish Seguridad Social number (NUSS/NAF, mod 97) and the French NIR (key 97 − n mod 97, Corsica 2A/2B, also when OCR reads 2A as 24); labels for regional health card codes (CIP, CIPA, NUHSA, TIS), numéro fiscal, CAF allocataire, numéro étranger/AGDREF, NEPH and Danish reg.nr./konto.
- Spanish (C/ Mayor, 12, 3º B), French (12 bis rue …, bd, quai) and Danish (Nørregade 12, 2. tv.; 1165 København K) addresses are found without a label.
- Employer numbers stay visible: the Spanish company NIF/CIF (checked with the AEAT rule, also after a "NIF" label), CCC, SIREN/SIRET, code APE/NAF, URSSAF and CVR. A number right after such a label is never taken for a personal one (a SIREN is also a valid Canadian SIN).
- India: driving licence numbers (state code, RTO, year, serial), EPIC voter IDs on Indian documents; labels for VID, UAN, ESIC, passport file number, ration card and PAN; only a person's or family's PAN is hidden. A masked Aadhaar ("XXXX XXXX 1234") stays as it is, as UIDAI allows. Addresses after S/O, D/O, W/O and C/O are found.
- China: the old 15-character foreign permanent resident card number, Home Return and mainland travel permit numbers on Chinese documents; labels for 卡号, 社会保障号码, 银行卡号 and 账号; addresses such as 北京市朝阳区建国路88号 without a label. The residence permit for Hong Kong, Macao and Taiwan residents and the 2023 foreign permanent resident card use the resident ID's 18-digit number and were already found.
- Australia: tax file numbers (mod 11), Medicare card numbers (check digit, issue number and IRN), Centrelink CRNs on Australian documents; labels for BSB and account numbers. The Medicare card is read as an ID card.
- Payment card numbers (16–19 digits, Luhn) on any document.
- Employer numbers stay visible: ABN, ACN, TAN, GSTIN (mod 36), a company's or firm's PAN, and the Chinese unified social credit code (GB 32100-2015).
- Twenty-four new synthetic documents (EAD, Medicare card, Quebec licence, Canadian PR card, Ontario health card, BC Services Card, UAE passport, Emirates ID front and back, UAE resident card, UAE licence, UK, German, Dutch, Spanish, French, Danish, Indian, Chinese and Australian payslips, Australian Medicare card), and three from the specimen review (German and French residence permits, 2021 UK licence); 78/78 fully right, 215/215 sensitive fields hidden, 209/209 kept.

## [1.1.0] - 2026-11-17

Build 15 (TestFlight; build 14 had the first tour). United States, Saudi Arabia and Egypt, the three largest download countries in the first month, and a short tour.

- Saudi Arabia and Egypt are supported (29 countries): Saudi passport, national ID, iqama (resident identity) and driving licence; Egyptian passport, national ID (front and back) and driving licence. Saudi identity and iqama numbers are checked with their Luhn digit; Egyptian national numbers by their birth date and governorate.
- Arabic text: Arabic-Indic digits (٠–٩) are read as digits, Arabic labels (رقم الهوية, الرقم القومي, العنوان …) find their values, and values beside a label are cut correctly on right-to-left lines. The unlabelled address on the front of the Egyptian ID is found from its position below the name.
- United States: green card USCIS#/A-number, passport card number, USCIS receipt numbers, "IDENTIFICATION CARD" state IDs. A date followed by the holder's sex ("17 AUG 1958 F") is no longer masked as a number. The passport MRZ is recovered on small scans by reading an enlarged crop.
- Eleven new synthetic documents; 54/54 fully right, 144/144 sensitive fields hidden, 134/134 kept.
- A short tour after installing and after each update with something new, three animated pages: official US passport, Chinese ID card and Dutch passport specimens masked by the real engine; the real watermark and JPG/PDF; a dotted globe that lights the 29 countries region by region and zooms in on Saudi Arabia and Egypt as new. Skip ends it at any page. It remembers only which tour revision was shown; raise `Tour.current` for the next update.
- Dark mode: the main action button (Continue, Share …) used white text on the pale accent; it now uses the dark accent text, like Scan.

## [1.0.0] - 2026-11-09

Build 13: the first App Store release candidate. The same app as 0.1.0 build 12, numbered 1.0.0 for the public release.

- Store listing, screenshots, support page and App Review notes prepared (docs/APP_STORE.md, SUPPORT.md).
- Known limits are listed in docs/KNOWN_ISSUES.md; review every mask before sharing.

## [0.1.0] - 2026-11-09

Build 12: bilingual address recovery. Uploaded 9 November at 11:09 Amsterdam time; Apple reports Processing. TestFlight installation availability is not yet confirmed.

- Recover Chinese address values when OCR merges the English translation with CJK text below a separate Chinese label. Preserve the translation, issuer stamp and adjacent dates.
- Keep existing portrait geometry at the owner's request. Record the four accepted specimen threshold exceptions with regression floors; retain the original global threshold and annotations.
- Complete the physical watermark/multi-page/manual-add journeys and record official-specimen results, expected failures and remaining measurement limits.

- Add repeatable physical-device recognition checks with test-only generated/official specimen resources, relative DEBUG fixture paths for UI tests and first-device registration support.
- Record iPhone launch/render/recognition/editor measurements and the partial hitch trace, with raw specimen coverage and explicitly accepted portrait exceptions.

Build 11: fixes from the requested three-skill audit. Uploaded 9 November at 09:08 Amsterdam time; Apple reports Processing. Installation availability is not yet confirmed.

- Import every PDF/scan page up to four; require explicit thumbnail selection from longer inputs instead of silently truncating. Decode selected pages serially and downsample photo/file images with ImageIO.
- Make Add box open an adjustable draft directly, with a native page menu for multi-page documents. Save commits and Cancel discards; retain semantic body/corner adjustment actions.
- Move the watermark separately on each page with direct dragging, Reset and accessibility move actions. Fit its selection bounds to the text; render final pixels off-main after Save and prevent stale-copy export.
- Serialize temporary export writes and background cleanup. Cancel active Vision requests on a best-effort basis and retain session-generation guards. Match the native launch background to Home.
- Stack page-selection rows at accessibility text sizes and shorten editing titles there. Preserve the logo-free Home, selected-C icon, offline processing and opaque flattened exports.
- Replace the shared-blank-raster performance fixture with four independently drawn pages; report measured limits in AUDIT rather than claiming device performance.

Build 10: document information and readable watermarks. Uploaded 8 November at 18:11 Amsterdam time; Apple reports Processing. Installation availability is not yet confirmed.

- Organize Documents by Passport, National ID card, Residence permit and Driving licence, with photo-page/front-and-back labels and searchable country profiles. Replace emoji regions and abbreviated document names with native navigation.
- Use two uniform translucent diagonal watermark lines instead of a decorated purpose stamp. Multiply blending preserves black printing before JPEG encoding; a light clipped pass keeps the watermark visible over opaque masks. Keep recipient, purpose and date inside every flattened page.
- Stack document icons above full-width text at accessibility sizes. Keep photos/PDF import and review reminders brief.

Build 9: privacy mark and quieter navigation. Uploaded 8 November at 17:48 Amsterdam time; Apple reports Processing. Installation availability is not yet confirmed.

- Adopt the owner-selected C AppIcon, with a larger corner lock and the existing paper/card/redaction identity. Match the privacy-cover mark to the selected artwork.
- Remove all brand text and logos from Home. Keep direct source actions and the Documents control; use compact inline functional titles elsewhere.
- Retain three reproducible privacy-logo studies for comparison.

Build 8: native Liquid Glass alignment. Uploaded 8 November at 17:36 Amsterdam time; Apple reports Processing. Installation availability is not yet confirmed.

- Adopt native glass/glassProminent source and action buttons on iOS 26+, grouping related controls with GlassEffectContainer. Keep standard iOS 18–25 fallbacks.
- Use a native leading title on Home and adaptive large content titles. Keep editor confirmation/cancellation in standard navigation positions.
- Replace custom opaque footer backings with safeAreaBar and the system scroll edge. Group editor controls in one regular-glass surface and unify content-group radii.
- Let native button styles supply label treatment and touch motion. Add increased-contrast variants for the app's text, separators and accent. Keep document pixels and opaque export masks unchanged.

Build 7: direct editing and explicit export. Uploaded 8 November at 16:46 Amsterdam time; App Store Connect confirms Processing. Installation availability is not yet confirmed.

- Completely redesign Home around one scan control and two lightweight import actions. Draw a coherent source icon family in the app's theme; remove the illustration, introduction heading, large source cards and all three-stage trackers.
- Add whole-mask dragging on Review and in the enlarged editor, preserving the polygon's shape and clamping it at page edges. Keep corner editing and outside-mask panning.
- Redesign the watermark as a smaller, lower, higher-contrast purpose stamp with distinct type sizes and fine rules. Keep long text, every-page marking and fully opaque redactions.
- Show JPG/PDF selection and separate Save/Share actions on the final preview. Save opens Files directly; PDF contains only flattened JPEG pixels without text layers, annotations or a metadata dictionary. Replace the ambiguous Done action with Close.
- Add restrained press feedback, pickup/save haptics and a checkmark transition after successful saving. Respect Reduce Motion and keep recognition/encoding off the main actor.

Build 6: MaskCopy, a document-focused workflow. Uploaded on 8 November at 13:26 Amsterdam time; Apple initially reported Processing; later App Store Connect verification confirmed internal installation of 0.1.0 (6). The backend title was separately saved as MaskCopy: Safe ID Copies.

- Rename the app's display/product name and GitHub repository to MaskCopy. Keep the existing bundle ID and internal module names so installed copies and TestFlight continue updating the same app.
- Rebuild Home around a document motif, one primary scan action and secondary photo/file sources. Use directly visible mask switches and explicit Hide → Watermark → Share stages.
- Replace pale masks with opaque charcoal. Burn recipient, purpose and date into every page as one diagonal watermark, using dark lettering on the document and light lettering on masked areas. Remove the separate footer.
- Keep watermark input local to its screen; render once off the main actor before showing the final copy, cache matching copies, and invalidate them after edits. Generate the JPEG only when sharing.
- Replace layout-driven zoom with native pinch, momentum and double-tap zoom. Keep corner targets at 44 screen points at every zoom and connect the editor presentation to its source document.
- Add copy-cancellation/cache regressions, every-page watermark checks, native zoom/target-size tests, an isolated synthetic-photo import journey and recorded launch/render metrics. Device frame pacing remains unverified.

Build 5: a quieter native interface and safer session flow.

- Replace the branded landing layout and floating preview cards with flat source choices, system typography, a cool neutral palette and one grey-blue accent. Keep the document prominent and explanation text brief.
- Move bulk mask switches into the native Masks menu. Make small masks easier to select and open the corner editor immediately after drawing a box.
- Keep Share to two labelled fields and one action. Tap the preview to inspect the complete copy with zoom; search countries in Documents.
- Decode imports off the main actor, show opening/reading progress and allow cancellation. Late import or recognition results cannot replace a newer session.
- Bind previews to the current document, masks and recipient details. Render previews in memory and write a JPEG only for an explicit Share action. Clean abandoned temporary copies on the next launch.
- Add app-state/file-lifecycle regressions and UI journeys for recovery, mask controls, keyboard entry and the native share sheet. The recognition engine and icon artwork are unchanged.

Build 4: precise photo review and readable copies.

- Tighten complete photo rectangles using verified frames, connected portrait pixels and neighbouring fields. Include pale shoulders on the Dutch D1 licence using its MRZ as a local anchor.
- Cover transparent and small secondary portraits on the reviewed Dutch ID/licence and Norwegian ID/licence specimens. Retry small passport faces in an enlarged crop, including the Chinese passport's secondary portrait.
- Adjust any existing mask with four draggable corners and 1–8× zoom. Save changes the export polygon; Cancel discards the edit.
- Replace black masks with an opaque blue-grey fill. Put recipient, purpose and date in a wrapping footer, with one light recipient watermark per page instead of dense repeated text.
- Preserve residual perspective while fitting individual text lines. Reject invalid correction geometry and keep source-coordinate metadata consistent if correction fails.
- Add Norwegian ID and paired-window synthetic regressions, an optional specimen annotation manifest for `maske eval`, and geometry/opaque-rendering tests. Device validation and remaining recognition limits are recorded in KNOWN_ISSUES.

Build 3: mask fixes from specimen testing.

- Keep estimated portrait masks within nearby field columns when several separate text rows mark the same boundary.
- Reject text fits that spread into adjacent rows or rotate away from the text. Use distinct Vision character boxes to guide cuts between labels and values.
- Correct the document orientation when the full OCR pass consistently finds upside-down text.
- Recover missing or split passport MRZ rows with a cropped OCR pass and row geometry. Recognise the one-line Dutch driving licence MRZ, including rows without fillers.
- Keep licence field rules off passports, recognise Norway's 4d value beside the expiry date, and stop the Chinese driving licence address mask before the issuer's stamp.
- Fail the synthetic check on missed or overmasked fields. Let the angle check compare against known field positions.

Build 2 (2026-11-07): masks that fit.

- Photos taken at an angle, turned or with background now work: the document is found, straightened and turned upright before anything is read, and that straightened document is what you review and share.
- Masks follow the text exactly: fitted to the ink of the characters, at the text's own angle, with a thin margin. A value next to its label no longer takes the label with it.
- The machine-readable zone mask covers its characters only, no longer the full width of the photo.
- The portrait mask uses the portrait's own edge when it has one.
- A supported list of 27 countries (Europe, North America, Australia and New Zealand, East and Southeast Asia); documents from elsewhere get a warning to check every box.
- Known problems are listed in docs/KNOWN_ISSUES.md.

Build 1:

The first prototype, for the team to try.

- Scan with the document camera, or choose photos, an image or a PDF; front and back become one copy.
- Finds the machine-readable zone (ICAO 9303 TD1, TD2, TD3 and the ISO 18013 licence line), personal and document numbers with their check digits for about 45 national formats, labelled fields in many languages, numbered licence fields (EU model, ISO 18013, AAMVA), the card access number, addresses, faces and barcodes.
- Recognises the document's kind and country, with profiles for 50 European countries, the US, Canada, Mexico, Australia, New Zealand, China, Hong Kong, Taiwan, Japan, South Korea, Singapore, Malaysia, India and Brazil.
- Review: tap a box to show or hide it, switch a whole kind on or off, draw your own boxes.
- The shared copy: masks painted in, the recipient, purpose and date written across it, at most 1600 pixels wide, no metadata. The temporary file is deleted when you are done.
- The `maske` tool and 41 synthetic documents to check the engine.
