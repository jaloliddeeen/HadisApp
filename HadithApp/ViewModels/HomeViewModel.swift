//
//  HomeViewModel.swift
//  HadithApp
//
//  Created by Jaloliddin Esonboyev on 29/12/2026.
//

import SwiftUI
import Combine

@MainActor
final class HomeViewModel: ObservableObject {
    @Published var searchText: String = ""
    @Published var showFeaturedCard: Bool = true
    @Published private(set) var hadithList: [Hadith] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let service: HadithService
    private var currentPage = 1
    private var lastPage = 1
    
    @Published private(set) var featuredHadithText: String = "«Amallar har dushanba, payshanba kunlari (Allohga) ko‘rsatiladi. Mening amalim ro‘zador bo‘lgan holimda ko‘rsatilishini...»"
    
    private let dismissedDateKey = "featured_card_dismissed_date"
    private let dailyHadithDateKey = "daily_hadith_date"
    private let dailyHadithTextKey = "daily_hadith_text"
    
    init(service: HadithService = HadithService()) {
        self.service = service
        restoreDailyCardState()
    }
    
    private var todayString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: Date())
    }
    
    var filteredHadith: [Hadith] {
        guard !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return hadithList
        }
        return hadithList.filter {
            $0.text.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var shouldShowFeaturedCard: Bool {
        showFeaturedCard && searchText.isEmpty
    }
    
    func loadHadith() async {
        isLoading = true
        errorMessage = nil
        currentPage = 1
        
        do {
            let result = try await service.fetchHadiths(page: currentPage)
            hadithList = result.items
            lastPage = result.lastPage
            updateDailyHadithIfNeeded(from: result.items)
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    func dismissFeaturedCard() {
        UserDefaults.standard.set(todayString, forKey: dismissedDateKey)
        withAnimation(.easeInOut(duration: 0.3)) {
            showFeaturedCard = false
        }
    }
    
    func clearSearch() {
        searchText = ""
    }
    
    private func restoreDailyCardState() {
        let defaults = UserDefaults.standard
        let dismissedDate = defaults.string(forKey: dismissedDateKey)
        showFeaturedCard = (dismissedDate != todayString)
        
        if defaults.string(forKey: dailyHadithDateKey) == todayString,
           let savedText = defaults.string(forKey: dailyHadithTextKey) {
            featuredHadithText = savedText
        }
    }
    
    private func updateDailyHadithIfNeeded(from items: [Hadith]) {
        let defaults = UserDefaults.standard
        guard defaults.string(forKey: dailyHadithDateKey) != todayString,
              let picked = items.randomElement()?.text,
              !picked.isEmpty else {
            return
        }
        
        featuredHadithText = picked
        defaults.set(todayString, forKey: dailyHadithDateKey)
        defaults.set(picked, forKey: dailyHadithTextKey)
    }
    
    func refreshHadith() async {
        errorMessage = nil
        let randomPage = Int.random(in: 1...max(lastPage, 1))
        
        do {
            let result = try await service.fetchHadiths(page: randomPage)
            hadithList = result.items.shuffled()
            currentPage = randomPage
            lastPage = result.lastPage
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    ///
    
    
    @Published var isLoadingMore: Bool = false

    func loadMoreIfNeeded(currentItem item: Hadith) async {
        guard !isLoadingMore,
              currentPage < lastPage,
              item.id == hadithList.last?.id else {
            return
        }
        
        isLoadingMore = true
        let nextPage = currentPage + 1
        
        do {
            let result = try await service.fetchHadiths(page: nextPage)
            hadithList.append(contentsOf: result.items)
            currentPage = nextPage
            lastPage = result.lastPage
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoadingMore = false
    }
    
    ///
    
//    private func loadSampleHadith() {
//        hadithList = [
//            Hadith(id: 1,
//                  text: "Abu Sa‘id Xudriy roziyallohu anhudan rivoyat qilinadi: «Nabiy sollallohu alayhi vasallam: «Yo‘llarda o‘tirishdan saqlaninglar!» dedilar. Shunda: «Boshqa ilojimiz yo‘q, chunki bu gaplashib o‘tiradigan joylarimizdir», deyishdi. U zot: «Agar o‘tirishdan boshqaga ko‘nmasangiz, u holda yo‘lning haqqini beringlar», dedilar. Ular: «Yo‘lning haqqi nima?» deyishdi. U zot: «Ko‘zni tiyish, ozor yetkazishdan tiyilish, salomga alik olish, ma’rufga buyurish va munkardan qaytarish», dedilar».",
//                  tags: ["sahih", "imom_buxoriy"],
//                  title: "Yo'lning haqqi",
//                  arabicText: "عَنْ أَبِي سَعِيدٍ الْخُدْرِيِّ رَضِيَ اللَّهُ عَنْهُ، عَنِ النَّبِيِّ صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ قَالَ: «إِيَّاكُمْ وَالْجُلُوسَ عَلَى الطُُّرُقَاتِ». فَقَالُوا: مَا لَنَا بُدٌّ، إِنَّمَا هِيَ مَجَالِسُنَا نَتَحَدَّثُ فِيهَا. قَالَ: «فَإِذَا أَبَيْتُمْ إِلاَّ الْمَجَالِسَ فَأَعْطُوا الطَّرِيقَ حَقَّهَا»، قَالُوا: وَمَا حَقُّ الطَّرِيقِ؟ قَالَ: «غَضُّ الْبَصَرِ، وَكَفُّ الأَذَى، وَرَدُّ السَّلاَمِ، وَالأَمْرُ بِالْمَعْرُوفِ، وَنَهْيٌ عَنِ الْمُنْكَرِ»",
//                  narrator: "Imom Buxoriy rivoyati"),
//            Hadith(id: 2, text: "Kim bir ro‘zadorga iftorlik bersa, bu uning uchun bir qul ozod qilish va gunohlari uchu...", tags: ["sahih", "sunan_sohiblari"]),
//            Hadith(id: 3, text: "Kim Ramazonni Makkada topsa va uning ro‘zasini tutsa unga yuz ming Ramazonnin...", tags: ["sahih", "ibn_moja"]),
//            Hadith(id: 4, text: "Kim nard o‘ynasa, batahqiq, Allohga va Uning Rasuliga osiy bo‘libdi»", tags: ["sahih", "abu_muso_ash'ariy"]),
//            Hadith(id: 5, text: "Ziyofat uch kun. Undan keyingisi sadaqadir»", tags: ["sahih", "abu_hurayra"]),
//            Hadith(id: 6, text: "Ey Ali, uch narsani ortga surmagin. Namozni vaqti kirganda, janoza hozir...", tags: ["sahih", "imom_ahmad", "imom_termiziy"]),
//            Hadith(id: 7, text: "Yo‘llarda o‘tirishdan saqlaninglar!» dedilar. Shunda: «Boshqa ilojimiz yo‘q, chunki bu...", tags: ["sahih", "imom_buxoriy"]),
//            Hadith(id: 8, text: "Kim bir ro‘zadorga iftorlik bersa, bu uning uchun bir qul ozod qilish va gunohlari uchu...", tags: ["sahih", "sunan_sohiblari"]),
//            Hadith(id: 9, text: "Kim Ramazonni Makkada topsa va uning ro‘zasini tutsa unga yuz ming Ramazonnin...", tags: ["sahih", "ibn_moja"]),
//            Hadith(id: 10, text: "Kim nard o‘ynasa, batahqiq, Allohga va Uning Rasuliga osiy bo‘libdi»", tags: ["sahih", "abu_muso_ash'ariy"]),
//            Hadith(id: 11, text: "Ziyofat uch kun. Undan keyingisi sadaqadir»", tags: ["sahih", "abu_hurayra"]),
//            Hadith(id: 12, text: "Ey Ali, uch narsani ortga surmagin. Namozni vaqti kirganda, janoza hozir...", tags: ["sahih", "imom_ahmad", "imom_termiziy"]),
//            Hadith(id: 13, text: "Ey Ali, uch narsani ortga surmagin. Namozni vaqti kirganda, janoza hozir...", tags: ["sahih", "imom_ahmad", "imom_termiziy"]),
//            Hadith(id: 14, text: "Yo‘llarda o‘tirishdan saqlaninglar!» dedilar. Shunda: «Boshqa ilojimiz yo‘q, chunki bu...", tags: ["sahih", "imom_buxoriy"]),
//            Hadith(id: 15, text: "Kim bir ro‘zadorga iftorlik bersa, bu uning uchun bir qul ozod qilish va gunohlari uchu...", tags: ["sahih", "sunan_sohiblari"]),
//            Hadith(id: 16, text: "Kim Ramazonni Makkada topsa va uning ro‘zasini tutsa unga yuz ming Ramazonnin...", tags: ["sahih", "ibn_moja"]),
//            Hadith(id: 17, text: "Kim nard o‘ynasa, batahqiq, Allohga va Uning Rasuliga osiy bo‘libdi»", tags: ["sahih", "abu_muso_ash'ariy"]),
//            Hadith(id: 18, text: "Ziyofat uch kun. Undan keyingisi sadaqadir»", tags: ["sahih", "abu_hurayra"]),
//            Hadith(id: 19, text: "Ey Ali, uch narsani ortga surmagin. Namozni vaqti kirganda, janoza hozir...", tags: ["sahih", "imom_ahmad", "imom_termiziy"])
//        ]
//    }
}
    
    
