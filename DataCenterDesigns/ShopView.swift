import SwiftUI
import WebKit

struct ShopView: View {
    var body: some View {
        NavigationView {
            ShopWebView(url: URL(string: "https://chaos-blueprint.replit.app/listing/2")!)
                .navigationTitle("Shop")
                .navigationBarTitleDisplayMode(.inline)
                .ignoresSafeArea(edges: .bottom)
        }
    }
}

struct ShopWebView: UIViewRepresentable {
    let url: URL

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {}
}
