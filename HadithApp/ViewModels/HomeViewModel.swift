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
    
    @Published private(set) var dailyHadith: Hadith?
    
    private let service: HadithService
    private var currentPage = 1
    private var lastPage = 1
    
    private var cancellables = Set<AnyCancellable>()
    private var cachedFeed: [Hadith] = []
    private var cachedPage = 1
    private var cachedLastPage = 1
    
    var featuredHadithText: String {
        dailyHadith?.text ?? "«Amallar har dushanba, payshanba kunlari (Allohga) ko‘rsatiladi. Mening amalim ro‘zador bo‘lgan holimda ko‘rsatilishini...»"
    }
    
    private let dismissedDateKey = "featured_card_dismissed_date"
    private let dailyHadithDateKey = "daily_hadith_date"
    private let dailyHadithDataKey = "daily_hadith_data"
    
    init(service: HadithService = HadithService()) {
        self.service = service
        restoreDailyCardState()
        setupSearchObserver()
    }
    
    private var todayString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: Date())
    }
    
    private var activeSearchQuery: String? {
        let trimmed = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? nil : trimmed
    }
    
    var filteredHadith: [Hadith] {
        hadithList
    }
    
    private func setupSearchObserver() {
        $searchText
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .removeDuplicates()
            .dropFirst()
            .debounce(for: .milliseconds(450), scheduler: RunLoop.main)
            .sink { [weak self] query in
                guard let self else { return }
                Task {
                    if query.isEmpty {
                        self.restoreCachedFeed()
                    } else {
                        await self.searchHadiths(query: query)
                    }
                }
            }
            .store(in: &cancellables)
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
            cachedFeed = result.items
            cachedPage = currentPage
            cachedLastPage = lastPage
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
           let data = defaults.data(forKey: dailyHadithDataKey),
           let savedHadith = try? JSONDecoder().decode(Hadith.self, from: data) {
            dailyHadith = savedHadith
        }
    }
    
    private func updateDailyHadithIfNeeded(from items: [Hadith]) {
        let defaults = UserDefaults.standard
        guard defaults.string(forKey: dailyHadithDateKey) != todayString || dailyHadith == nil,
              let picked = items.randomElement(),
              !picked.text.isEmpty,
              let encoded = try? JSONEncoder().encode(picked) else {
            return
        }
        
        dailyHadith = picked
        defaults.set(todayString, forKey: dailyHadithDateKey)
        defaults.set(encoded, forKey: dailyHadithDataKey)
}
    
    func refreshHadith() async {
        errorMessage = nil
        let randomPage = Int.random(in: 1...max(lastPage, 1))
        
        do {
            let result = try await service.fetchHadiths(page: randomPage, searchEnglish: activeSearchQuery)
            hadithList = result.items.shuffled()
            currentPage = randomPage
            lastPage = result.lastPage
            
            if activeSearchQuery == nil {
                cachedFeed = hadithList
                cachedPage = randomPage
                cachedLastPage = lastPage
            }
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    private func searchHadiths(query: String) async {
        isLoading = true
        errorMessage = nil
        currentPage = 1
        
        do {
            let result = try await service.fetchHadiths(page: 1, searchEnglish: query)
            guard activeSearchQuery == query else { return }
            hadithList = result.items
            lastPage = result.lastPage
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    private func restoreCachedFeed() {
        errorMessage = nil
        if !cachedFeed.isEmpty {
            hadithList = cachedFeed
            currentPage = cachedPage
            lastPage = cachedLastPage
        } else {
            Task { await loadHadith() }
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
            let result = try await service.fetchHadiths(page: nextPage, searchEnglish: activeSearchQuery)
            hadithList.append(contentsOf: result.items)
            currentPage = nextPage
            lastPage = result.lastPage
            
            if activeSearchQuery == nil {
                cachedFeed = hadithList
                cachedPage = currentPage
                cachedLastPage = lastPage
            }
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoadingMore = false
    }
}
