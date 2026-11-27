//
//  Bundle+AppInfo.swift
//  CineTrack
//
//  Created by Mehmet Jiyan Atalay on 27.11.2026.
//

import Foundation

extension Bundle {
    /// Uygulamanın pazarlama sürümü (CFBundleShortVersionString), ör. "1.0".
    var appVersion: String {
        object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "—"
    }

    /// Uygulamanın build numarası (CFBundleVersion).
    var buildNumber: String {
        object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "—"
    }
}
