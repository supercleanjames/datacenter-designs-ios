import SwiftUI

struct FeaturedView: View {
    let blueprints = [
        Blueprint(title: "Commercial Office Building", price: "₿0.0041 (~$389)", downloads: 187, description: "Full architectural blueprint for a modern commercial office building. Includes floor plans, electrical, HVAC, and network layout.", icon: "building.2.fill"),
        Blueprint(title: "Data Center Server Room", price: "₿0.0035 (~$330)", downloads: 94, description: "Enterprise-grade server room design with redundant power, cooling zones, and cable management systems.", icon: "server.rack"),
        Blueprint(title: "Network Operations Center", price: "₿0.0028 (~$265)", downloads: 62, description: "24/7 NOC design with monitoring stations, display walls, and emergency power systems.", icon: "network"),
        Blueprint(title: "Colocation Facility", price: "₿0.0055 (~$520)", downloads: 41, description: "Multi-tenant colocation data center with customer cages, power distribution, and security.", icon: "lock.shield.fill"),
    ]

    var body: some View {
        NavigationView {
            ZStack {
                Color(red: 0.05, green: 0.05, blue: 0.15).ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 0) {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Featured Blueprints")
                                    .font(.title.bold())
                                    .foregroundColor(.white)
                                Text("Professional data center designs")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            Spacer()
                            Label("187+ Downloads", systemImage: "arrow.down.circle.fill")
                                .font(.caption.bold())
                                .foregroundColor(.blue)
                                .padding(8)
                                .background(Color.blue.opacity(0.15))
                                .cornerRadius(8)
                        }
                        .padding()

                        ForEach(blueprints) { bp in
                            BlueprintCard(blueprint: bp)
                        }
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

struct Blueprint: Identifiable {
    let id = UUID()
    let title: String
    let price: String
    let downloads: Int
    let description: String
    let icon: String
}

struct BlueprintCard: View {
    let blueprint: Blueprint

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: blueprint.icon)
                    .font(.title2)
                    .foregroundColor(.blue)
                    .frame(width: 44, height: 44)
                    .background(Color.blue.opacity(0.15))
                    .cornerRadius(10)

                VStack(alignment: .leading, spacing: 2) {
                    Text(blueprint.title)
                        .font(.headline)
                        .foregroundColor(.white)
                    Text(blueprint.price)
                        .font(.subheadline.bold())
                        .foregroundColor(.blue)
                }
                Spacer()
                Label("\(blueprint.downloads)", systemImage: "arrow.down")
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Text(blueprint.description)
                .font(.caption)
                .foregroundColor(.gray)
                .lineLimit(3)

            Link(destination: URL(string: "https://chaos-blueprint.replit.app/listing/2")!) {
                HStack {
                    Image(systemName: "bitcoinsign.circle.fill")
                    Text("Purchase with Bitcoin")
                        .fontWeight(.semibold)
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(Color.blue)
                .cornerRadius(10)
            }
        }
        .padding()
        .background(Color.white.opacity(0.04))
        .cornerRadius(16)
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.blue.opacity(0.2), lineWidth: 1))
        .padding(.horizontal)
        .padding(.bottom, 12)
    }
}
