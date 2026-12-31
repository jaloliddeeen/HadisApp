//
//  FeaturedHadithCard.swift
//  HadithApp
//
//  Created by Jaloliddin Esonboyev on 09/08/2026.
//

import SwiftUI

struct FeaturedHadithCard: View {
    let title: String = "Daily hadith"
    let text: String
    var onClose: (() -> Void)? = nil
    var onMoreDetails: (() -> Void)? = nil
    
    private let accentGreen = Color(hex: "169C54")
        
    var body: some View {
        GroupBox {
            VStack(alignment: .leading, spacing: 8) {
                Text("\(text)")
                    .font(.body.weight(.medium))
                    .foregroundColor(.primary)
                    .lineLimit(3)
                
                Button(action: { onMoreDetails?() }) {
                    HStack(spacing: 6) {
                        Text("Read full")
                        Image(systemName: "arrow.right")
                    }
                    .font(.subheadline.weight(.semibold))
                }
                .buttonStyle(.bordered)
                .tint(accentGreen)
                .padding(.top, 4)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.top, 6)
        } label: {
            HStack {
                Label(title, systemImage: "timer")
                    .font(.headline)
                    .foregroundStyle(accentGreen)
                
                Spacer()
                
                Button(action: { onClose?() }) {
                    Image(systemName: "xmark.circle.fill")
                        .symbolRenderingMode(.hierarchical)
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Yopish")
            }
        }
    }
}

#Preview {
    FeaturedHadithCard(text: "«Deeds are shown every Monday, Thursday (to Allah). My act is to be shown in my fasting state...»")
        .padding()
}
