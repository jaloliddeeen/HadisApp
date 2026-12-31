//
//  HadithDetailsViewModel.swift
//  HadithApp
//
//  Created by Jaloliddin Esonboyev on 31/12/2026.
//


import SwiftUI
import Combine

@MainActor
final class HadithDetailsViewModel: ObservableObject {
    let hadis: HadithDetailsFoundation
    @Published var isBookmarked: Bool = false
    
    // Upd: Persist bookmarked hadith IDs in UserDefaults
    private let bookmarksKey = "bookmarked_hadith_ids"
    
    init(hadis: HadithDetailsFoundation) {
        self.hadis = hadis
        self.isBookmarked = Self.loadBookmarkedIDs().contains(hadis.id)
    }
    
    var shareText: String {
        var parts: [String] = []
        if let title = hadis.title, !title.isEmpty {
            parts.append(title)
        }
        if let arabic = hadis.arabicText, !arabic.isEmpty {
            parts.append(arabic)
        }
        parts.append(hadis.text)
        if let narrator = hadis.narrator, !narrator.isEmpty {
            parts.append("— \(narrator)")
        }
        return parts.joined(separator: "\n\n")
    }
    
    func toggleBookmark() {
        var ids = Self.loadBookmarkedIDs()
        if isBookmarked {
            ids.remove(hadis.id)
        } else {
            ids.insert(hadis.id)
        }
        UserDefaults.standard.set(Array(ids), forKey: bookmarksKey)
        
        withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
            isBookmarked.toggle()
        }
    }
    
    private static func loadBookmarkedIDs() -> Set<Int> {
        let saved = UserDefaults.standard.array(forKey: "bookmarked_hadith_ids") as? [Int] ?? []
        return Set(saved)
    }
}
