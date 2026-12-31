//
//  HadithRowView.swift
//  HadithApp
//
//  Created by Jaloliddin Esonboyev on 09/08/2026.
//

import SwiftUI

struct HadithRowView: View {
    let index: Int
    let hadith: Hadith
    
    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            Text("\(index)")
                .font(.subheadline.weight(.semibold))
                .monospacedDigit()
                .foregroundColor(.primary)
                .frame(width: 32, height: 32)
                .background(.black.opacity(0.08), in: Circle())
            
            VStack(alignment: .leading, spacing: 6) {
                
                if let narrator = hadith.narrator, !narrator.isEmpty {
                    Text(narrator)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
                
                Text("«\(hadith.text)»")
                    .font(.body)
                    .fontWeight(.medium)
                    .foregroundColor(.primary)
                    .lineLimit(2)
                
                
            }
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    List {
        HadithRowView(
            index: 1,
            hadith: Hadith(
                id: 1,
                text: "Yo‘llarda o‘tirishdan saqlaninglar!",
                tags: ["sahih", "imom_buxoriy"],
                narrator: "Imom Buxoriy rivoyati"
            )
        )
    }
    .listStyle(.plain)
}
