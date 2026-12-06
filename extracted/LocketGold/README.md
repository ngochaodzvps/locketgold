# Locket Gold — SwiftUI UI Demo

Native SwiftUI iOS interface concept. This project is a **visual demo only**:
- The upgrade button does not upgrade or modify any Locket account.
- The DNS button does not download or install a configuration profile.
- Form values are not sent to a server or stored.

## Requirements
- macOS with Xcode
- iOS deployment target: 15.0
- Bundle identifier in the project: `dev.mhao.locketgold`

## Open and build
1. Open `LocketGold.xcodeproj` in Xcode.
2. Select the `LocketGold` scheme.
3. In Signing & Capabilities, select your development team if signing is required.
4. Select an iPhone simulator and press Run to preview.
5. To create an IPA for a device, select **Any iOS Device (arm64)**, then Product → Archive.
6. In Organizer, select the archive → Distribute App → choose the appropriate export/signing method available to your Apple account.

An exported IPA must be signed with a certificate/profile suitable for the intended installation method. ESign signing is a separate step; use a certificate and provisioning profile you are authorized to use.

## Project layout
- `App/`: app entry and root view
- `Views/`: screen-level SwiftUI views
- `Components/`: reusable UI components
- `Managers/`: theme and toast managers
- `Models/`: lightweight view data
