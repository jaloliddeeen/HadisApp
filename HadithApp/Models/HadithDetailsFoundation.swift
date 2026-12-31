//
//  HadisDetailsFoundation.swift
//  HadisApp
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

    init(from hadis: Hadith) {
        self.id = hadis.id
        self.text = hadis.text
        self.title = hadis.title
        self.arabicText = hadis.arabicText
        self.narrator = hadis.narrator  
    }
}
