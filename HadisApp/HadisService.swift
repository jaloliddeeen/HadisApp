//
//  HadisService.swift
//  HadisApp
//
//  Created by Jaloliddin Esonboyev on 30/12/2026.
//

import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case invalidResponse
    case decodingError
    
    var errorDescription: String? {
        switch self {
        case .invalidURL: return "Noto‘g‘ri URL manzil."
        case .invalidResponse: return "Serverdan javob olishda xatolik."
        case .decodingError: return "Ma’lumotlarni o‘qishda xatolik."
        }
    }
}

final class HadisService {
    private let baseURL = "https://hadithapi.com/api/hadiths"
    
    private let apiKey = "https://hadithapi.com/api/hadiths/?apiKey=$2y$10$xy0LW2h0j8z73xcdifajutFPOJjSzPwS10eVMYk4QXodgX3edG"
    
    func fetchHadiths(
        page: Int = 1,
        paginate: Int = 25,
        book: String? = nil,
        status: String? = nil,
        searchEnglish: String? = nil
    ) async throws -> (items: [Hadis], lastPage: Int) {
        var components = URLComponents(string: baseURL)
        var queryItems: [URLQueryItem] = [
            URLQueryItem(name: "apiKey", value: apiKey),
            URLQueryItem(name: "page", value: String(page)),
            URLQueryItem(name: "paginate", value: String(paginate))
        ]
        
        if let book, !book.isEmpty {
            queryItems.append(URLQueryItem(name: "book", value: book))
        }
        if let status, !status.isEmpty {
            queryItems.append(URLQueryItem(name: "status", value: status))
        }
        if let searchEnglish, !searchEnglish.isEmpty {
            queryItems.append(URLQueryItem(name: "hadithEnglish", value: searchEnglish))
        }
        
        components?.queryItems = queryItems
        
        guard let url = components?.url else {
            throw NetworkError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.invalidResponse
        }
        
        do {
            let decoded = try JSONDecoder().decode(HadithAPIResponse.self, from: data)
            let items = decoded.hadiths.data.map { $0.toHadis() }
            return (items, decoded.hadiths.lastPage)
        } catch {
            throw NetworkError.decodingError
        }
    }
}
