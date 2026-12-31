//
//  HadithDetailsView.swift
//  HadithApp
//
//  Created by Jaloliddin Esonboyev on 10/08/2026.
//

import SwiftUI

struct HadithDetailsView: View {
    @StateObject private var viewModel: HadithDetailsViewModel
    @State private var textScale: Double = 1.0
    
    init(hadith: HadithDetailsFoundation) {
        _viewModel = StateObject(wrappedValue: HadithDetailsViewModel(hadith: hadith))
    }
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                if let title = viewModel.hadith.title {
                    Text(title)
                        .font(.title2.bold())
                        .foregroundColor(.primary)
                }
                
                if let arabicText = viewModel.hadith.arabicText {
                    Text(arabicText)
                        .font(.system(size: 20 * textScale, design: .serif))
                        .multilineTextAlignment(.trailing)
                        .frame(maxWidth: .infinity, alignment: .trailing)
                        .lineSpacing(8)
                        .padding(.vertical, 4)
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    if let narrator = viewModel.hadith.narrator {
                        Text(narrator)
                            .font(.subheadline)
                            .italic()
                            .foregroundColor(.secondary)
                    }
                    
                    Text(viewModel.hadith.text)
                        .font(.system(size: 17 * textScale))
                        .foregroundColor(.primary)
                        .lineSpacing(6)
                        .textSelection(.enabled)
                }
                
                
                Divider()
                    .padding(.vertical, 8)
                
            }
            .padding(.horizontal)
            .padding(.vertical, 24)
        }
        .navigationBarTitleDisplayMode(.inline)
        
        .toolbar {
            ToolbarItemGroup(placement: .topBarTrailing) {
                Button(action: viewModel.toggleBookmark) {
                    Image(systemName: viewModel.isBookmarked ? "bookmark.fill" : "bookmark")
                        .foregroundStyle(viewModel.isBookmarked ? Color(hex: "169C54") : .primary)
                }
                .accessibilityLabel("Saved")
                
                ShareLink(item: viewModel.shareText) {
                    Image(systemName: "square.and.arrow.up")
                }
                .accessibilityLabel("Share")
                
                Menu {
                    Button("Small") { textScale = 0.85 }
                    Button("Medium") { textScale = 1.0 }
                    Button("Large") { textScale = 1.25 }
                } label: {
                    Image(systemName: "textformat.size")
                }
                .accessibilityLabel("Text size")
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
    NavigationStack {
        HadithDetailsView(
            hadith: HadithDetailsFoundation(
                id: 1,
                title: "Yo'lning haqqi",
                arabicText: "عَنْ أَبِي سَعِيدٍ الْخُدْرِيِّ رَضِيَ اللَّهُ عَنْهُ، عَنِ النَّبِيِّ صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ قَالَ: «إِيَّاكُمْ وَالْجُلُوسَ عَلَى الطُُّرُقَاتِ». فَقَالُوا: مَا لَنَا بُدٌّ، إِنَّمَا هِيَ مَجَالِسُنَا نَتَحَدَّثُ فِيهَا. قَالَ: «فَإِذَا أَبَيْتُمْ إِلاَّ الْمَجَالِسَ فَأَعْطُوا الطَّرِيقَ حَقَّهَا»، قَالُوا: وَمَا حَقُّ الطَّرِيقِ؟ قَالَ: «غَضُّ الْبَصَرِ، وَكَفُّ الأَذَى، وَرَدُّ السَّلاَمِ، وَالأَمْرُ بِالْمَعْرُوفِ، وَنَهْيٌ عَنِ الْمُنْكَرِ»",
                text: "Abu Sa‘id Xudriy roziyallohu anhudan rivoyat qilinadi: «Nabiy sollallohu alayhi vasallam: «Yo‘llarda o‘tirishdan saqlaninglar!» dedilar. Shunda: «Boshqa ilojimiz yo‘q, chunki bu gaplashib o‘tiradigan joylarimizdir», deyishdi. U zot: «Agar o‘tirishdan boshqaga ko‘nmasangiz, u holda yo‘lning haqqini beringlar», dedilar. Ular: «Yo‘lning haqqi nima?» deyishdi. U zot: «Ko‘zni tiyish, ozor yetkazishdan tiyilish, salomga alik olish, ma’rufga buyurish va munkardan qaytarish», dedilar».",
                narrator: "Imom Buxoriy rivoyati"
            )
        )
    }
}

