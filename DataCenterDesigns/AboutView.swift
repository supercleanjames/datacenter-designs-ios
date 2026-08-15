import SwiftUI

struct AboutView: View {
    var body: some View {
        NavigationView {
            ZStack {
                Color(red: 0.05, green: 0.05, blue: 0.15).ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 20) {
                        Image(systemName: "server.rack")
                            .font(.system(size: 64))
                            .foregroundColor(.blue)
                            .padding(.top, 40)

                        Text("DataCenter Designs")
                            .font(.title.bold())
                            .foregroundColor(.white)

                        Text("Professional architectural blueprints for modern data centers, server rooms, and technology facilities. Trusted by infrastructure engineers worldwide.")
                            .font(.body)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)

                        VStack(spacing: 12) {
                            InfoRow(label: "Total Downloads", value: "187+")
                            InfoRow(label: "Payment", value: "Bitcoin Only")
                            InfoRow(label: "Format", value: "Digital PDF")
                            InfoRow(label: "License", value: "Commercial Use")
                            InfoRow(label: "Website", value: "chaos-blueprint.replit.app")
                        }
                        .padding()
                        .background(Color.white.opacity(0.05))
                        .cornerRadius(16)
                        .padding(.horizontal)

                        Link(destination: URL(string: "https://chaos-blueprint.replit.app/listing/2")!) {
                            HStack {
                                Image(systemName: "globe")
                                Text("Browse All Designs")
                                    .fontWeight(.bold)
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(12)
                            .padding(.horizontal)
                        }

                        Spacer()
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

struct InfoRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label).foregroundColor(.gray)
            Spacer()
            Text(value).foregroundColor(.blue).fontWeight(.medium)
        }
    }
}
