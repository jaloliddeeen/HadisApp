//
//  HadithDetailsView.swift
//  HadithApp
//
//  Created by Jaloliddin Esonboyev on 10/08/2026.
//

import SwiftUI

struct HadithDetailsView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var viewModel: HadithDetailsViewModel
    
    init(hadith: HadithDetailsFoundation) {
        _viewModel = StateObject(wrappedValue: HadithDetailsViewModel(hadith: hadith))
    }
    
    var body: some View {
        VStack(spacing: 0) {
            topNavigationBar
                .padding(.horizontal)
                .padding(.vertical, 10)
                .background(.ultraThinMaterial)
            
            ScrollView(.vertical, showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    if let title = viewModel.hadith.title {
                        Text(title)
                            .font(.system(size: 22, weight: .bold))
                            .foregroundColor(.primary)
                    }
                    
                    if let arabicText = viewModel.hadith.arabicText {
                        Text(arabicText)
                            .font(.system(size: 20, design: .serif))
                            .multilineTextAlignment(.trailing)
                            .frame(maxWidth: .infinity, alignment: .trailing)
                            .lineSpacing(8)
                            .padding(.vertical, 4)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        if let narrator = viewModel.hadith.narrator {
                            Text(narrator)
                                .font(.system(size: 14, weight: .medium))
                                .italic()
                                .foregroundColor(.secondary)
                        }
                        
                        Text(viewModel.hadith.text)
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
                Button(action: viewModel.toggleBookmark) {
                    Image(systemName: viewModel.isBookmarked ? "bookmark.fill" : "bookmark")
                        .font(.system(size: 24, weight: .medium))
                        .foregroundStyle(viewModel.isBookmarked ? Color(hex: "169C54") : .primary)
                }
                
                ShareLink(item: viewModel.shareText) {
                    Image(systemName: "square.and.arrow.up")
                        .font(.system(size: 24, weight: .medium))
                        .foregroundStyle(.primary)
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
        hadith: HadithDetailsFoundation(
            id: 1,
            title: "Yo'lning haqqi",
            arabicText: "عَنْ أَبِي سَعِيدٍ الْخُدْرِيِّ رَضِيَ اللَّهُ عَنْهُ، عَنِ النَّبِيِّ صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ قَالَ: «إِيَّاكُمْ وَالْجُلُوسَ عَلَى الطُُّرُقَاتِ». فَقَالُوا: مَا لَنَا بُدٌّ، إِنَّمَا هِيَ مَجَالِسُنَا نَتَحَدَّثُ فِيهَا. قَالَ: «فَإِذَا أَبَيْتُمْ إِلاَّ الْمَجَالِسَ فَأَعْطُوا الطَّرِيقَ حَقَّهَا»، قَالُوا: وَمَا حَقُّ الطَّرِيقِ؟ قَالَ: «غَضُّ الْبَصَرِ، وَكَفُّ الأَذَى، وَرَدُّ السَّلاَمِ، وَالأَمْرُ بِالْمَعْرُوفِ، وَنَهْيٌ عَنِ الْمُنْكَرِ»",
            text: "Abu Sa‘id Xudriy roziyallohu anhudan rivoyat qilinadi: «Nabiy sollallohu alayhi vasallam: «Yo‘llarda o‘tirishdan saqlaninglar!» dedilar. Shunda: «Boshqa ilojimiz yo‘q, chunki bu gaplashib o‘tiradigan joylarimizdir», deyishdi. U zot: «Agar o‘tirishdan boshqaga ko‘nmasangiz, u holda yo‘lning haqqini beringlar», dedilar. Ular: «Yo‘lning haqqi nima?» deyishdi. U zot: «Ko‘zni tiyish, ozor yetkazishdan tiyilish, salomga alik olish, ma’rufga buyurish va munkardan qaytarish», dedilar».",
            narrator: "Imom Buxoriy rivoyati"
        )
    )
}

