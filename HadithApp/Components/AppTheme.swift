//
//  AppTheme.swift
//  HadithApp
//
//  Created by Jaloliddin Esonboyev on 10/08/2026.
//

import SwiftUI

enum AppTheme: String, CaseIterable, Identifiable {
    case system = "Tizim"
    case light = "Yorug‘"
    case dark = "Qorong‘u"
    
    var id: String { self.rawValue }
    
    var colorScheme: ColorScheme? {
        switch self {
        case .light: return .light
        case .dark: return .dark
        case .system: return nil
        }
    }
}
