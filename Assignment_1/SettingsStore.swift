//
//  SettingsStore.swift
//  Assignment_1
//
//  Created by Jr . on 10/16/25.
//

import SwiftUI

enum SettingsKeys {
    static let theme = "settngs.theme"
    static let fontSize = "settings.fontSize"
    static let accent = "settings.accent"
}

enum Theme: String, CaseIterable, Identifiable {
    case light, dark, system
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .light: return "Light"
        case .dark: return "Dark"
        case .system: return "System"
        }
    }
    var colorScheme: ColorScheme? {
        switch self {
        case .light: return .light
        case .dark: return .dark
        case .system: return nil
        }
    }
}

enum Accent: String, CaseIterable, Identifiable {
    case orange, blue, green, yellow, purple
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .orange: return "Orange"
        case .blue: return "Blue"
        case .green: return "Green"
        case .yellow: return "Yellow"
        case .purple: return "Purple"
        }
    }
    var swiftUIColor: Color {
        switch self {
        case .orange: return .orange
        case .blue: return .blue
        case .green: return .green
        case .yellow: return .yellow
        case .purple: return .purple
        }
    }
}


struct Settings {
    @AppStorage(SettingsKeys.theme) var themeRaw: String = Theme.system.rawValue
    @AppStorage(SettingsKeys.fontSize) var fontSize: Double = 14.0
    @AppStorage(SettingsKeys.accent) var accentRaw: String = Accent.orange.rawValue
    
    var theme: Theme {
        get { Theme(rawValue: themeRaw) ?? .system }
        set { themeRaw = newValue.rawValue }
    }
    var accent: Accent {
        get { Accent(rawValue: accentRaw) ?? .orange }
        set { accentRaw = newValue.rawValue }
    }
}
