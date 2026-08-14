import SwiftUI

struct ShopView: View {
    var body: some View {
        NavigationStack {
            WebView(url: URL(string: "https://architectural-blueprints-iqczguwj.myshopify.com")!)
                .navigationTitle("Shop")
                .navigationBarTitleDisplayMode(.inline)
                .background(Color.appBackground)
        }
    }
}

#Preview { ShopView() }
