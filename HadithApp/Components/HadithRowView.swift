//
//  HadisRowView.swift
//  HadisApp
//
//  Created by Jaloliddin Esonboyev on 09/08/2026.
//

import SwiftUI

struct HadithRowView: View {
    let index: Int
    let hadis: Hadith
    
    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            
            Text("\(index)")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.green)
                .frame(width: 32, height: 32)
                .background(.green.opacity(0.1))
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 8) {
                
                Text("«\(hadis.text)»")
                    .font(.body)
                    .fontWeight(.medium)
                    .foregroundColor(.primary)
                    .lineLimit(2)
                
                HStack(spacing: 8) {
                    ForEach(hadis.tags, id: \.self) { tag in
                        Text("#\(tag)")
                            .font(.caption)
                            .foregroundStyle(.gray)
                    }
                }
            }
        }
        .padding(.vertical, 8)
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
