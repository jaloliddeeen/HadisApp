//
//  HadithAppApp.swift
//  HadithApp
//
//  Created by Jaloliddin Esonboyev on 09/08/2026.
//

import SwiftUI

@main
struct HadithApp: App {
    @AppStorage("isDarkMode") private var isDarkMode: Bool = false
    
    var body: some Scene {
        WindowGroup {
            SplashScreenView()
                .preferredColorScheme(isDarkMode ? .dark : .light)
        }
    }
}
