//
//  AboutHeaderView.swift
//  CineTrack
//
//  Created by Mehmet Jiyan Atalay on 27.11.2026.
//

import SwiftUI

/// About ekranının üst kısmı: uygulama ikonu tarzında marka karosu, uygulama adı ve sürüm.
struct AboutHeaderView: View {
    private let tileSize: CGFloat = 88

    var body: some View {
        VStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(Color(.launchBackground))
                .frame(width: tileSize, height: tileSize)
                .overlay {
                    BrandMarkView(size: tileSize * 0.72)
                }
                .shadow(color: .black.opacity(0.15), radius: 6, y: 3)
                .accessibilityHidden(true)

            Text("CineTrack")
                .font(.title2.bold())

            Text("Version \(Bundle.main.appVersion) (\(Bundle.main.buildNumber))")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
    }
}

#Preview {
    AboutHeaderView()
}
