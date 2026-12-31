//
//  HadithDetailsFoundation.swift
//  HadithApp
//
//  Created by Jaloliddin Esonboyev on 10/08/2026.
//

import Foundation

struct HadithDetailsFoundation: Identifiable {
    let id: Int
    let title: String?
    let arabicText: String?
    let text: String
    let narrator: String?
    
    init(
        id: Int,
        title: String? = nil,
        arabicText: String? = nil,
        text: String,
        narrator: String? = nil
    ) {
        self.id = id
        self.title = title
        self.arabicText = arabicText
        self.text = text
        self.narrator = narrator
    }

    init(from hadith: Hadith) {
        self.id = hadith.id
        self.text = hadith.text
        self.title = hadith.title
        self.arabicText = hadith.arabicText
        self.narrator = hadith.narrator
    }
}
