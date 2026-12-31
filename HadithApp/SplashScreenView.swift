//
//  SplashScreenView.swift
//  HadithApp
//
//  Created by Jaloliddin Esonboyev on 10/08/2026.
//

import SwiftUI

struct SplashScreenView: View {
    @State private var isActive: Bool = false
    @State private var opacity: Double = 0.5
    @State private var scale: CGFloat = 0.8
    
    var body: some View {
        if isActive {
            HomeView()
        } else {
            ZStack {
                Color(Color(hex: "169C54"))
                    .ignoresSafeArea()
                
                VStack(spacing: 16) {
                    Image("logo_svg")
                        .font(.system(size: 60))
                        .foregroundColor(.white)
                        
                }
                .scaleEffect(scale)
                .opacity(opacity)
                .onAppear {
                    withAnimation(.easeOut(duration: 1.0)) {
                        self.scale = 1.0
                        self.opacity = 1.0
                    }
                }
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        self.isActive = true
                    }
                }
            }
        }
    }
}

#Preview {
    SplashScreenView()
}
