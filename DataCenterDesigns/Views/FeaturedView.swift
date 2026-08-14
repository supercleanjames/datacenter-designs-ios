import SwiftUI

struct FeaturedView: View {
    private let categories = [
        ("Server Room Layouts", "Rack-ready plans for efficient, scalable deployments.", "server.rack"),
        ("Network Infrastructure", "Structured cabling and resilient network topologies.", "network"),
        ("Power & Cooling Systems", "Critical power, airflow, and thermal-management detail.", "bolt.fill"),
        ("Commercial Office Buildings", "187 downloads • ₿0.0041 / ~$389", "building.2.fill")
    ]
    @State private var showingBlueprints = false

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 16) {
                    Text("FEATURED BLUEPRINTS")
                        .font(.title2.bold()).frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(.white).padding(.bottom, 4)
                    ForEach(categories, id: \.0) { category in
                        VStack(alignment: .leading, spacing: 12) {
                            Image(systemName: category.2).font(.title).foregroundStyle(Color.accentBlue)
                            Text(category.0).font(.headline).foregroundStyle(.white)
                            Text(category.1).font(.subheadline).foregroundStyle(Color.steelSilver)
                            Button("View Blueprint") { showingBlueprints = true }
                                .font(.subheadline.bold()).foregroundStyle(Color.accentBlue)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading).padding(18)
                        .background(Color.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 16))
                        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.steelSilver.opacity(0.18)))
                    }
                }.padding()
            }
            .background(Color.appBackground.ignoresSafeArea())
            .navigationTitle("Featured")
            .sheet(isPresented: $showingBlueprints) {
                NavigationStack { WebView(url: URL(string: "https://data-center-designs.replit.app/")!).navigationTitle("Blueprints").navigationBarTitleDisplayMode(.inline) }
            }
        }
    }
}

#Preview { FeaturedView() }
