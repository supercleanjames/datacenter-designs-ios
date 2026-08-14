import SwiftUI

struct DesignsView: View {
    @State private var destination: Destination?

    private enum Destination: Identifiable {
        case designs, shop
        var id: String { self == .designs ? "designs" : "shop" }
        var title: String { self == .designs ? "Browse Designs" : "Visit Store" }
        var url: URL {
            switch self {
            case .designs: return URL(string: "https://data-center-designs.replit.app/")!
            case .shop: return URL(string: "https://architectural-blueprints-iqczguwj.myshopify.com")!
            }
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                LinearGradient(colors: [.accentBlue.opacity(0.22), .clear], startPoint: .topTrailing, endPoint: .center)
                    .ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        Spacer(minLength: 28)
                        Image(systemName: "building.2.crop.circle.fill")
                            .font(.system(size: 62))
                            .foregroundStyle(Color.accentBlue)
                            .shadow(color: .accentBlue.opacity(0.55), radius: 14)
                        Text("DATA CENTER\nDESIGNS")
                            .font(.system(size: 38, weight: .black, design: .rounded))
                            .tracking(1.5)
                            .foregroundStyle(.white)
                        Text("Premium Architecture Blueprints")
                            .font(.title3.weight(.medium))
                            .foregroundStyle(Color.steelSilver)
                        HStack(spacing: 8) {
                            Image(systemName: "arrow.down.circle.fill")
                            Text("187+ Downloads")
                        }
                        .font(.subheadline.weight(.bold))
                        .foregroundStyle(Color.appBackground)
                        .padding(.horizontal, 14).padding(.vertical, 8)
                        .background(Color.steelSilver, in: Capsule())

                        VStack(spacing: 12) {
                            Button { destination = .designs } label: {
                                Label("Browse Designs", systemImage: "square.grid.2x2.fill")
                                    .primaryButtonStyle()
                            }
                            Button { destination = .shop } label: {
                                Label("Visit Store", systemImage: "cart.fill")
                                    .secondaryButtonStyle()
                            }
                        }
                        .padding(.top, 12)

                        Text("Engineered for the infrastructure that powers tomorrow.")
                            .font(.footnote)
                            .foregroundStyle(Color.steelSilver.opacity(0.8))
                            .padding(.top, 10)
                    }
                    .padding(24)
                }
            }
            .navigationTitle("Designs")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(item: $destination) { item in
                NavigationStack {
                    WebView(url: item.url)
                        .navigationTitle(item.title)
                        .navigationBarTitleDisplayMode(.inline)
                }
            }
        }
    }
}

private extension View {
    func primaryButtonStyle() -> some View {
        self.frame(maxWidth: .infinity).font(.headline).foregroundStyle(.white).padding()
            .background(Color.accentBlue, in: RoundedRectangle(cornerRadius: 14))
    }
    func secondaryButtonStyle() -> some View {
        self.frame(maxWidth: .infinity).font(.headline).foregroundStyle(Color.steelSilver).padding()
            .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.steelSilver.opacity(0.7), lineWidth: 1))
    }
}

#Preview { DesignsView() }
