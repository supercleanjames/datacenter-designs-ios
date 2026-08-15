import SwiftUI
import WebKit

struct DesignsView: View {
    var body: some View {
        NavigationView {
            WebView(url: URL(string: "https://data-center-designs.replit.app")!)
                .navigationTitle("Designs")
                .navigationBarTitleDisplayMode(.inline)
                .ignoresSafeArea(edges: .bottom)
        }
    }
}

struct WebView: UIViewRepresentable {
    let url: URL

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        let webView = WKWebView(frame: .zero, configuration: config)
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {}
}
