//
//  HadisDetailsView.swift
//  HadisApp
//
//  Created by Jaloliddin Esonboyev on 10/08/2026.
//

import SwiftUI

struct HadithDetailsView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var isBookMarked: Bool = false
    
    let hadis: HadithDetailsFoundation
    
    let relatedHadis: [Hadith] = [
        Hadith(
            id: 7,
            text: "Nabiy (sollallohu alayhi va sallam)ning orqa tomonlarida turgan sahobalarini ham...",
            tags: ["sahih", "imom_buxoriy", "imom_muslim"]
        ),
        Hadith(
            id: 88,
            text: "Ey Ali, uch narsani ortga surmagin. Namozni vaqti kirganda, janoza hozir...",
            tags: ["sahih", "imom_ahmad", "imom_termiziy"]
        ),
        Hadith(
            id: 211,
            text: "Kim tahoratini mukammal qilsa, so‘ngra ikki rakat namozni xushu va xuzu ila o‘qisa...",
            tags: ["sahih", "imom_ahmad"]
        )
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            topNavigationBar
                .padding(.horizontal)
                .padding(.vertical, 10)
                .background(.ultraThinMaterial)
            
            ScrollView(.vertical, showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    if let title = hadis.title {
                        Text(title)
                            .font(.system(size: 22, weight: .bold))
                            .foregroundColor(.primary)
                    }
                    
                    if let arabicText = hadis.arabicText {
                        Text(arabicText)
                            .font(.system(size: 20, design: .serif))
                            .multilineTextAlignment(.trailing)
                            .frame(maxWidth: .infinity, alignment: .trailing)
                            .lineSpacing(8)
                            .padding(.vertical, 4)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        if let narrator = hadis.narrator {
                            Text(narrator)
                                .font(.system(size: 14, weight: .medium))
                                .italic()
                                .foregroundColor(.secondary)
                        }
                        
                        Text(hadis.text)
                            .font(.body)
                            .foregroundColor(.primary)
                            .lineSpacing(6)
                    }
                    
                    
                    Divider()
                        .padding(.vertical, 8)
                    
//                    similarHadithSection
                }
                .padding(.horizontal)
                .padding(.vertical, 24)
            }
        }
        .navigationBarHidden(true)
    }
    
    private var topNavigationBar: some View {
        HStack{
            Button(action: { dismiss() }) {
                Image(systemName: "arrow.left")
                    .font(.system(size: 24, weight: .medium))
                    .foregroundColor(.primary)
            }
            
            Spacer()
            
            HStack(spacing: 20) {
                Button(action: {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                        isBookMarked.toggle()
                    }
                }) {
                    Image(systemName: isBookMarked ? "bookmark.fill" : "bookmark")
                        .font(.system(size: 24, weight: .medium))
                        .foregroundColor(isBookMarked ? Color(hex: "169C54") : .primary)
                }
                
                Button(action: {}) {
                    Image(systemName: "square.and.arrow.up")
                        .font(.system(size: 24, weight: .medium))
                        .foregroundColor(.primary)
                }
                
                Button(action: {}) {
                    Image(systemName: "slider.horizontal.3")
                        .font(.system(size: 24, weight: .medium))
                        .foregroundColor(.primary)
                }
            }
        }
    }
    
//    private var similarHadithSection: some View {
//        VStack(alignment: .leading, spacing: 14) {
//            Text("O'xshash hadislar")
//                .font(.system(size: 20, weight: .bold))
//            
//            LazyVStack(alignment: .leading, spacing: 12) {
//                ForEach(relatedHadith) { item in
//                    HadithRowView(index: item.id, hadith: item)
//                    
//                    if item.id != relatedHadith.last?.id {
//                        Divider()
//                            .padding(.leading, 46)
//                    }
//                }
//            }
//        }
//    }
}

#Preview {
    HadithDetailsView(
        hadis: HadithDetailsFoundation(
            id: 1,
            title: "Yo'lning haqqi",
            arabicText: "عَنْ أَبِي سَعِيدٍ الْخُدْرِيِّ رَضِيَ اللَّهُ عَنْهُ، عَنِ النَّبِيِّ صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ قَالَ: «إِيَّاكُمْ وَالْجُلُوسَ عَلَى الطُُّرُقَاتِ». فَقَالُوا: مَا لَنَا بُدٌّ، إِنَّمَا هِيَ مَجَالِسُنَا نَتَحَدَّثُ فِيهَا. قَالَ: «فَإِذَا أَبَيْتُمْ إِلاَّ الْمَجَالِسَ فَأَعْطُوا الطَّرِيقَ حَقَّهَا»، قَالُوا: وَمَا حَقُّ الطَّرِيقِ؟ قَالَ: «غَضُّ الْبَصَرِ، وَكَفُّ الأَذَى، وَرَدُّ السَّلاَمِ، وَالأَمْرُ بِالْمَعْرُوفِ، وَنَهْيٌ عَنِ الْمُنْكَرِ»",
            text: "Abu Sa‘id Xudriy roziyallohu anhudan rivoyat qilinadi: «Nabiy sollallohu alayhi vasallam: «Yo‘llarda o‘tirishdan saqlaninglar!» dedilar. Shunda: «Boshqa ilojimiz yo‘q, chunki bu gaplashib o‘tiradigan joylarimizdir», deyishdi. U zot: «Agar o‘tirishdan boshqaga ko‘nmasangiz, u holda yo‘lning haqqini beringlar», dedilar. Ular: «Yo‘lning haqqi nima?» deyishdi. U zot: «Ko‘zni tiyish, ozor yetkazishdan tiyilish, salomga alik olish, ma’rufga buyurish va munkardan qaytarish», dedilar».",
            narrator: "Imom Buxoriy rivoyati"
        )
    )
}

