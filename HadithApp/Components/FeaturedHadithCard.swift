//
//  FeaturedHadisCard.swift
//  HadisApp
//
//  Created by Jaloliddin Esonboyev on 09/08/2026.
//

import SwiftUI

struct FeaturedHadithCard: View {
    let title: String = "Kun hadisi"
    let subtitle: String = "Rasululloh sollallohu alayhi va sallam:"
    let text: String
    var onClose: (() -> Void)? = nil
    var onMoreDetails: (() -> Void)? = nil
        
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8){
                Image(systemName: "timer")
                    .foregroundColor(Color(hex: "169C54"))
                
                Text(title)
                    .font(.headline)
                    .fontWeight(.semibold)
                
                Spacer()
                
                Button(action: {
                    onClose?()
                }) {
                    Image(systemName: "xmark")
                        .font(.caption)
                        .foregroundStyle(.gray)
                }
            }
            
            Text(subtitle)
                .font(.body)
                .foregroundStyle(.secondary)
            
            Text("\(text)")
                .font(.body)
                .fontWeight(.bold)
                .foregroundColor(.primary)
                .lineLimit(3)
            
            Button(action: { onMoreDetails?() }) {
                HStack(spacing: 6) {
                    Text("Batafsil")
                        .font(.system(size: 14, weight: .semibold))
                    Image(systemName: "arrow.right")
                        .font(.system(size: 12, weight: .semibold))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(.green.opacity(0.1))
                .foregroundColor(Color(hex: "169C54"))
                .cornerRadius(8)
            }
            .padding(.top, 4)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color(.systemGray4), lineWidth: 1)
        )
    }
}

#Preview {
    HadithRowView(
        index: 1,
        hadis: Hadith(
            id: 1,
            text: "Yo‘llarda o‘tirishdan saqlaninglar!",
            tags: ["sahih", "imom_buxoriy"]
        )
    )
}
