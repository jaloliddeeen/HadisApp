//
//  HadisRowView.swift
//  HadisApp
//
//  Created by Jaloliddin Esonboyev on 09/08/2026.
//

import SwiftUI

struct HadithRowView: View {
    let index: Int
    let hadith: Hadith
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Text("\(index)")
                .font(.subheadline.weight(.semibold))
                .monospacedDigit()
                .foregroundColor(.green)
                .frame(width: 32, height: 32)
                .background(.green.opacity(0.12), in: Circle())
            
            VStack(alignment: .leading, spacing: 6) {
                Text("«\(hadith.text)»")
                    .font(.body)
                    .fontWeight(.medium)
                    .foregroundColor(.primary)
                    .lineLimit(2)
                
                if !hadith.tags.isEmpty {
                    HStack(spacing: 8) {
                        ForEach(hadith.tags, id: \.self) { tag in
                            Text("#\(tag)")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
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
                tags: ["sahih", "imom_buxoriy"]
            )
        )
    }
    .listStyle(.plain)
}
