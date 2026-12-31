//
//  HadithService.swift
//  HadithApp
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
        case .invalidURL: return "Wrong URL address"
        case .invalidResponse: return "Error while taking information from API"
        case .decodingError: return "Error on reading the message"
        }
    }
}

final class HadithService {
    private let baseURL = "https://hadithapi.com/api/hadiths"
    
    private var apiKey: String {
        guard let url = Bundle.main.url(forResource: "Secrets", withExtension: "plist"),
              let dict = NSDictionary(contentsOf: url) as? [String: Any],
              let key = dict["HADITH_API_KEY"] as? String,
              !key.isEmpty else {
            fatalError("Missing Secrets.plist or HADITH_API_KEY")
        }
        return key
    }
    func fetchHadiths(
        page: Int = 1,
        paginate: Int = 25,
        book: String? = nil,
        status: String? = nil,
        searchEnglish: String? = nil
    ) async throws -> (items: [Hadith], lastPage: Int) {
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
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        if httpResponse.statusCode == 404 {
            return ([], 1)
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.invalidResponse
        }
        
        do {
            let decoded = try JSONDecoder().decode(HadithAPIResponse.self, from: data)
            let items = decoded.hadiths.data.map { $0.toHadith() }
            return (items, decoded.hadiths.lastPage)
        } catch {
            throw NetworkError.decodingError
        }
    }
}
