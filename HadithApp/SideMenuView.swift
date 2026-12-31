//
//  SideMenuView.swift
//  HadithApp
//
//  Created by Jaloliddin Esonboyev on 10/08/2026.
//

import SwiftUI

struct SideMenuView: View {
    @Binding var isShowing: Bool
    @AppStorage("isDarkMode") private var isDarkMode: Bool = false
    
    var body: some View {
        ZStack(alignment: .leading) {
            if isShowing {
                Color.black.opacity(0.4)
                    .ignoresSafeArea()
                    .transition(.opacity)
                    .onTapGesture {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                            isShowing = false
                        }
                    }
            }
            
            if isShowing {
                HStack(spacing: 0) {
                    VStack(alignment: .leading, spacing: 24) {
                        
                        VStack(alignment: .leading, spacing: 20) {
                            Button(action: {}) {
                                HStack(spacing: 12) {
                                    Image(systemName: "bookmark")
                                        .font(.system(size: 20))
                                    Text("Saqlangan hadislar")
                                        .font(.system(size: 16, weight: .medium))
                                }
                                .foregroundColor(.primary)
                            }
                            
                            Button(action: {}) {
                                HStack(spacing: 12) {
                                    Image(systemName: "info.circle")
                                        .font(.system(size: 20))
                                    Text("Ilova haqida")
                                        .font(.system(size: 16, weight: .medium))
                                }
                                .foregroundColor(.primary)
                            }
                        }
                        .padding(.top, 60)
                        
                        Divider()
                        
                        Toggle(isOn: $isDarkMode) {
                            Text("Tungi rejim")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(.primary)
                        }
                        .tint(Color(hex: "169C54"))
                        
                        Spacer()
                        
                        Text("Hadis ilovasi. 2026. v1.0.0.")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                            .padding(.bottom, 20)
                    }
                    .padding(.horizontal, 20)
                    .frame(width: UIScreen.main.bounds.width * 0.75, alignment: .leading)
                    .background(Color(uiColor: .systemBackground))
                    .ignoresSafeArea()
                    
                    Spacer()
                }
                .transition(.move(edge: .leading)) 
            }
        }
        .animation(.easeInOut(duration: 0.25), value: isShowing)
    }
}

#Preview {
    SideMenuView(isShowing: .constant(true))
}
