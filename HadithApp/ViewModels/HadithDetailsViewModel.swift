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
    let hadith: HadithDetailsFoundation
    @Published var isBookmarked: Bool = false
    
    private let bookmarksKey = "bookmarked_hadith_ids"
    
    init(hadith: HadithDetailsFoundation) {
        self.hadith = hadith
        self.isBookmarked = Self.loadBookmarkedIDs().contains(hadith.id)
    }
    
    var shareText: String {
        var parts: [String] = []
        if let title = hadith.title, !title.isEmpty {
            parts.append(title)
        }
        if let arabic = hadith.arabicText, !arabic.isEmpty {
            parts.append(arabic)
        }
        parts.append(hadith.text)
        if let narrator = hadith.narrator, !narrator.isEmpty {
            parts.append("— \(narrator)")
        }
        return parts.joined(separator: "\n\n")
    }
    
    func toggleBookmark() {
        var ids = Self.loadBookmarkedIDs()
        if isBookmarked {
            ids.remove(hadith.id)
        } else {
            ids.insert(hadith.id)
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
