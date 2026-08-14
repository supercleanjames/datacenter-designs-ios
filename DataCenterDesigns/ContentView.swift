import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            DesignsView()
                .tabItem { Label("Designs", systemImage: "building.2") }

            ShopView()
                .tabItem { Label("Shop", systemImage: "cart") }

            FeaturedView()
                .tabItem { Label("Featured", systemImage: "ruler") }

            AboutView()
                .tabItem { Label("About", systemImage: "info.circle") }
        }
        .tint(.accentBlue)
    }
}

extension Color {
    static let appBackground = Color(red: 13 / 255, green: 17 / 255, blue: 23 / 255)
    static let accentBlue = Color(red: 0 / 255, green: 136 / 255, blue: 255 / 255)
    static let steelSilver = Color(red: 192 / 255, green: 192 / 255, blue: 192 / 255)
}

#Preview { ContentView() }
