//
//  AboutView.swift
//  CineTrack
//
//  Created by Mehmet Jiyan Atalay on 27.11.2026.
//

import SwiftUI

/// Uygulama hakkında ekranı: sürüm, TMDB atfı, geliştirici iletişimi ve gizlilik notu.
struct AboutView: View {
    @Environment(\.dismiss) private var dismiss

    private static let developerName = "Mehmet Jiyan Atalay"
    private static let contactURL = URL(string: "mailto:jiyanatalay@icloud.com")!
    /// docs/privacy.md, GitHub Pages ile yayınlanır.
    private static let privacyPolicyURL = URL(string: "https://jiyanatalay.github.io/CineTrack/privacy/")!

    var body: some View {
        NavigationStack {
            List {
                Section {
                    AboutHeaderView()
                }
                .listRowBackground(Color.clear)

                Section("Data Source") {
                    TMDBAttributionView()
                }

                Section("Developer") {
                    LabeledContent("Developer", value: Self.developerName)
                    Link(destination: Self.contactURL) {
                        LabeledContent("Contact", value: "jiyanatalay@icloud.com")
                    }
                }

                Section("Privacy") {
                    Text("Your library, ratings and reviews are stored only on this device. CineTrack doesn't require an account and doesn't collect personal data.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Link("Privacy Policy", destination: Self.privacyPolicyURL)
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("About")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
        .presentationDetents([.large])
    }
}

#Preview {
    AboutView()
}
