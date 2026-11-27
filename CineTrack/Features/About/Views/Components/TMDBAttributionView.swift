//
//  TMDBAttributionView.swift
//  CineTrack
//
//  Created by Mehmet Jiyan Atalay on 27.11.2026.
//

import SwiftUI

/// TMDB kullanım koşullarının istediği atıf: resmi logo ve zorunlu bildirim metni.
/// Logo, CineTrack markasından daha küçük tutulmalı.
struct TMDBAttributionView: View {
    private static let websiteURL = URL(string: "https://www.themoviedb.org")!

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image("TMDBLogo")
                .resizable()
                .scaledToFit()
                .frame(height: 20)
                .accessibilityLabel("The Movie Database (TMDB)")

            Text("This product uses the TMDB API but is not endorsed or certified by TMDB.")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            Link("Visit themoviedb.org", destination: Self.websiteURL)
                .font(.subheadline)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    List {
        TMDBAttributionView()
    }
}
