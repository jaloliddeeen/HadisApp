//
//  HomeView.swift
//  HadisApp
//
//  Created by Jaloliddin Esonboyev on 09/08/2026.
//

import SwiftUI

struct HomeView: View {
    
    @State private var searchText: String = ""
    @State private var showFeaturedCard: Bool = true
    @FocusState private var isSearchFocused: Bool
    @State private var showSideMenu: Bool = false
    
    let sampleHadis: [Hadis] = [
        Hadis(id: 1,
              text: "Abu Sa‘id Xudriy roziyallohu anhudan rivoyat qilinadi: «Nabiy sollallohu alayhi vasallam: «Yo‘llarda o‘tirishdan saqlaninglar!» dedilar. Shunda: «Boshqa ilojimiz yo‘q, chunki bu gaplashib o‘tiradigan joylarimizdir», deyishdi. U zot: «Agar o‘tirishdan boshqaga ko‘nmasangiz, u holda yo‘lning haqqini beringlar», dedilar. Ular: «Yo‘lning haqqi nima?» deyishdi. U zot: «Ko‘zni tiyish, ozor yetkazishdan tiyilish, salomga alik olish, ma’rufga buyurish va munkardan qaytarish», dedilar».",
              tags: ["sahih", "imom_buxoriy"],
              title: "Yo'lning haqqi",
              arabicText: "عَنْ أَبِي سَعِيدٍ الْخُدْرِيِّ رَضِيَ اللَّهُ عَنْهُ، عَنِ النَّبِيِّ صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ قَالَ: «إِيَّاكُمْ وَالْجُلُوسَ عَلَى الطُُّرُقَاتِ». فَقَالُوا: مَا لَنَا بُدٌّ، إِنَّمَا هِيَ مَجَالِسُنَا نَتَحَدَّثُ فِيهَا. قَالَ: «فَإِذَا أَبَيْتُمْ إِلاَّ الْمَجَالِسَ فَأَعْطُوا الطَّرِيقَ حَقَّهَا»، قَالُوا: وَمَا حَقُّ الطَّرِيقِ؟ قَالَ: «غَضُّ الْبَصَرِ، وَكَفُّ الأَذَى، وَرَدُّ السَّلاَمِ، وَالأَمْرُ بِالْمَعْرُوفِ، وَنَهْيٌ عَنِ الْمُنْكَرِ»",
              narrator: "Imom Buxoriy rivoyati"),
        Hadis(id: 2, text: "Kim bir ro‘zadorga iftorlik bersa, bu uning uchun bir qul ozod qilish va gunohlari uchu...", tags: ["sahih", "sunan_sohiblari"]),
        Hadis(id: 3, text: "Kim Ramazonni Makkada topsa va uning ro‘zasini tutsa unga yuz ming Ramazonnin...", tags: ["sahih", "ibn_moja"]),
        Hadis(id: 4, text: "Kim nard o‘ynasa, batahqiq, Allohga va Uning Rasuliga osiy bo‘libdi»", tags: ["sahih", "abu_muso_ash'ariy"]),
        Hadis(id: 5, text: "Ziyofat uch kun. Undan keyingisi sadaqadir»", tags: ["sahih", "abu_hurayra"]),
        Hadis(id: 6, text: "Ey Ali, uch narsani ortga surmagin. Namozni vaqti kirganda, janoza hozir...", tags: ["sahih", "imom_ahmad", "imom_termiziy"]),
        Hadis(id: 7, text: "Yo‘llarda o‘tirishdan saqlaninglar!» dedilar. Shunda: «Boshqa ilojimiz yo‘q, chunki bu...", tags: ["sahih", "imom_buxoriy"]),
        Hadis(id: 8, text: "Kim bir ro‘zadorga iftorlik bersa, bu uning uchun bir qul ozod qilish va gunohlari uchu...", tags: ["sahih", "sunan_sohiblari"]),
        Hadis(id: 9, text: "Kim Ramazonni Makkada topsa va uning ro‘zasini tutsa unga yuz ming Ramazonnin...", tags: ["sahih", "ibn_moja"]),
        Hadis(id: 10, text: "Kim nard o‘ynasa, batahqiq, Allohga va Uning Rasuliga osiy bo‘libdi»", tags: ["sahih", "abu_muso_ash'ariy"]),
        Hadis(id: 11, text: "Ziyofat uch kun. Undan keyingisi sadaqadir»", tags: ["sahih", "abu_hurayra"]),
        Hadis(id: 12, text: "Ey Ali, uch narsani ortga surmagin. Namozni vaqti kirganda, janoza hozir...", tags: ["sahih", "imom_ahmad", "imom_termiziy"]),
        Hadis(id: 13, text: "Ey Ali, uch narsani ortga surmagin. Namozni vaqti kirganda, janoza hozir...", tags: ["sahih", "imom_ahmad", "imom_termiziy"]),
        Hadis(id: 14, text: "Yo‘llarda o‘tirishdan saqlaninglar!» dedilar. Shunda: «Boshqa ilojimiz yo‘q, chunki bu...", tags: ["sahih", "imom_buxoriy"]),
        Hadis(id: 15, text: "Kim bir ro‘zadorga iftorlik bersa, bu uning uchun bir qul ozod qilish va gunohlari uchu...", tags: ["sahih", "sunan_sohiblari"]),
        Hadis(id: 16, text: "Kim Ramazonni Makkada topsa va uning ro‘zasini tutsa unga yuz ming Ramazonnin...", tags: ["sahih", "ibn_moja"]),
        Hadis(id: 17, text: "Kim nard o‘ynasa, batahqiq, Allohga va Uning Rasuliga osiy bo‘libdi»", tags: ["sahih", "abu_muso_ash'ariy"]),
        Hadis(id: 18, text: "Ziyofat uch kun. Undan keyingisi sadaqadir»", tags: ["sahih", "abu_hurayra"]),
        Hadis(id: 19, text: "Ey Ali, uch narsani ortga surmagin. Namozni vaqti kirganda, janoza hozir...", tags: ["sahih", "imom_ahmad", "imom_termiziy"])
    ]
    
    var filteredHadis: [Hadis] {
        if searchText.isEmpty {
            return sampleHadis
        } else {
            return sampleHadis.filter { $0.text.localizedCaseInsensitiveContains(searchText) }
        }
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                VStack(spacing: 0) {
                    headerView
                        .padding(.horizontal, 8)
                        .padding(.bottom, 10)
                        .background(.ultraThinMaterial)
                    
                    ScrollView(.vertical, showsIndicators: false) {
                        VStack(alignment: .leading, spacing: 20) {
                            Spacer()
                            
                            searchBar
                            
                            if showFeaturedCard && searchText.isEmpty {
                                FeaturedHadisCard (
                                    text: "«Amallar har dushanba, payshanba kunlari (Allohga) ko‘rsatiladi. Mening amalim ro‘zador bo‘lgan holimda ko‘rsatilishini...»",
                                    onClose: {
                                        withAnimation(.easeInOut(duration: 0.3)) {
                                            showFeaturedCard = false
                                        }
                                    }
                                )
                                .transition(.opacity.combined(with: .scale))
                            }
                            Text("Hadislar")
                                .font(.title)
                                .fontWeight(.bold)
                                .padding(.top, 4)
                            
                            if filteredHadis.isEmpty {
                                VStack(spacing: 12) {
                                    Image(systemName: "magnifyingglass")
                                        .font(.system(size: 40))
                                        .foregroundColor(.gray.opacity(0.6))
                                        .padding(12)
                                    
                                    Text("Hech narsa topilmadi")
                                        .font(.headline)
                                        .foregroundColor(.primary)
                                        .padding(.bottom, -4)
                                    
                                    Text("“\(searchText)” bo‘yicha hech qanday natija topilmadi")
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                        .multilineTextAlignment(.center)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 40)
                            } else {
                                LazyVStack(alignment: .leading, spacing: 10) {
                                    ForEach(filteredHadis.indices, id: \.self) { index in
                                        let item = filteredHadis[index]
                                        
                                        NavigationLink(destination: HadisDetailsView(hadis: HadisDetailsFoundation(from: item))) {
                                            HadisRowView(index: index + 1, hadis: item)
                                        }
                                        .buttonStyle(PlainButtonStyle())
                                        
                                        if index < filteredHadis.count - 1 {
                                            Divider()
                                                .padding(.leading, 46)
                                        }
                                    }
                                }
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 24)
                    }
                }
                .navigationBarHidden(true)
                SideMenuView(isShowing: $showSideMenu)
            }
        }
    }
    
    private var headerView: some View {
        HStack {
            Button(action: {
                withAnimation(.easeInOut(duration: 0.25)) {
                    showSideMenu.toggle()
                }
            }) {
                Image(systemName: "line.3.horizontal")
                    .font(.system(size: 24, weight: .regular))
                    .foregroundColor(.primary)
            }
            
            Spacer()
            
            Image("logo_small_svg")
                .resizable()
                .scaledToFit()
                .frame(width: 40, height: 50)
            
            Spacer()
            
            Button(action: {}) {
                Image(systemName: "bell")
                    .font(.system(size: 24, weight: .regular))
                    .foregroundColor(.primary)
            }
            
        }
    }
    
    private var searchBar: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)
            
            TextField("Hadislarni izlash", text: $searchText)
                .focused($isSearchFocused)
                .autocorrectionDisabled()
            
            if !searchText.isEmpty {
                Button(action: {
                    searchText = ""
                    isSearchFocused = false
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.gray)
                }
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color(.systemGray4), lineWidth: 1)
        )
    }
}

#Preview {
    HomeView()
}
