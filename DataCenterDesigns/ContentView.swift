import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            DesignsView()
                .tabItem { Label("Designs", systemImage: "doc.richtext.fill") }
            ShopView()
                .tabItem { Label("Shop", systemImage: "bag.fill") }
            FeaturedView()
                .tabItem { Label("Featured", systemImage: "star.fill") }
            AboutView()
                .tabItem { Label("About", systemImage: "info.circle.fill") }
        }
        .accentColor(.blue)
        .preferredColorScheme(.dark)
    }
}
