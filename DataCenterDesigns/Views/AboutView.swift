import SwiftUI

struct AboutView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    Image(systemName: "building.2.crop.circle.fill").font(.system(size: 58)).foregroundStyle(Color.accentBlue)
                    Text("Built for critical infrastructure.").font(.title.bold()).foregroundStyle(.white)
                    Text("Data Center Designs is a premium marketplace for practical, professional data center and architecture blueprints.")
                    InfoRow(icon: "bitcoinsign.circle.fill", title: "Bitcoin accepted", detail: "Purchase selected blueprints with Bitcoin.")
                    InfoRow(icon: "person.3.fill", title: "Professional architects", detail: "Plans are created for serious commercial and technical projects.")
                    InfoRow(icon: "shield.checkered", title: "Designed with confidence", detail: "A focused catalog for modern infrastructure planning.")
                }
                .foregroundStyle(Color.steelSilver).padding(24)
            }
            .background(Color.appBackground.ignoresSafeArea())
            .navigationTitle("About")
        }
    }
}

private struct InfoRow: View {
    let icon: String; let title: String; let detail: String
    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: icon).foregroundStyle(Color.accentBlue).font(.title3)
            VStack(alignment: .leading, spacing: 4) { Text(title).font(.headline).foregroundStyle(.white); Text(detail).font(.subheadline) }
        }
    }
}
#Preview { AboutView() }
