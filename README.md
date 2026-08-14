# DataCenter Designs iOS

A polished SwiftUI native shell for the Data Center Designs premium blueprint marketplace. It includes an in-app browsing experience for the design catalog and Shopify storefront, native featured-category cards, and marketplace information.

## Requirements
- Xcode 15 or newer
- iOS 16.0+
- An Apple Developer signing team for device distribution/App Store builds

## Open and run
1. Clone this repository.
2. Open `DataCenterDesigns.xcodeproj` in Xcode.
3. Select the `DataCenterDesigns` scheme and an iOS simulator or device.
4. For a physical device, select your Apple Developer team in **Signing & Capabilities**.
5. Build and run.

The app bundle identifier is `com.datacenter.designs`. The design catalog and shop load in secure `WKWebView` instances. `Info.plist` includes an App Transport Security exception for compatible web content; review and narrow this setting before App Store submission if it is not required.

## CI
`codemagic.yaml` contains a Codemagic workflow that builds directly from the `.xcodeproj` and uses the shared `DataCenterDesigns` scheme.
