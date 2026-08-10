//
//  Hadis.swift
//  HadisApp
//
//  Created by Jaloliddin Esonboyev on 09/08/2026.
//

import Foundation

struct Hadis: Identifiable, Codable {
    let id: Int
    let text: String
    let tags: [String]
    var isFeatured: Bool = false
    
    var title: String? = nil
    var arabicText: String? = nil
    var narrator: String? = nil
}
