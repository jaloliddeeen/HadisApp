//
//  Hadis.swift
//  HadisApp
//
//  Created by Jaloliddin Esonboyev on 09/08/2026.
//

import Foundation

struct Hadith: Identifiable, Codable {
    let id: Int
    let text: String
    let tags: [String]
    var isFeatured: Bool = false
    
    var title: String? = nil
    var arabicText: String? = nil
    var narrator: String? = nil
}


struct HadithAPIResponse: Codable {
    let status: Int
    let message: String
    let hadiths: HadithPage
}

struct HadithPage: Codable {
    let currentPage: Int
    let data: [HadithDTO]
    let lastPage: Int
    let perPage: Int
    let total: Int
    
    enum CodingKeys: String, CodingKey {
        case currentPage = "current_page"
        case data
        case lastPage = "last_page"
        case perPage = "per_page"
        case total
    }
}

struct HadithDTO: Codable {
    let id: Int
    let hadithNumber: String?
    let englishNarrator: String?
    let hadithEnglish: String?
    let hadithArabic: String?
    let bookSlug: String?
    let status: String?
    
    func toHadis() -> Hadith {
        var tags: [String] = []
        if let status = status, !status.isEmpty {
            tags.append(status.lowercased())
        }
        if let bookSlug = bookSlug, !bookSlug.isEmpty {
            tags.append(bookSlug)
        }
        
        return Hadith(
            id: id,
            text: hadithEnglish ?? hadithArabic ?? "",
            tags: tags,
            title: hadithNumber.map { "Hadith #\($0)" },
            arabicText: hadithArabic,
            narrator: englishNarrator
        )
    }
}
