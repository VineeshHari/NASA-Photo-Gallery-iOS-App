//
//  APIService.swift
//  NASA Photo Gallery App
//
//  Created by ViNEESH HS on 19/12/25.
//

import Foundation

final class APIService {
    static let shared = APIService()
    private init() {}

    private let apiKey = "DEMO_KEY"

    func fetchAPOD(date: String?, retry: Int = 1) async throws -> APOD {
        var components = URLComponents(string: "https://api.nasa.gov/planetary/apod")
        components?.queryItems = [
            URLQueryItem(name: "api_key", value: apiKey),
            URLQueryItem(name: "hd", value: "true")
        ]
        if let date {
            components?.queryItems?.append(URLQueryItem(name: "date", value: date))
        }

        guard let url = components?.url else { throw APIError.invalidURL }

        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            guard (response as? HTTPURLResponse)?.statusCode == 200 else {
                throw APIError.invalidResponse
            }
            return try JSONDecoder().decode(APOD.self, from: data)
        } catch {
            if retry > 0 {
                return try await fetchAPOD(date: date, retry: retry - 1)
            }
            throw APIError.network
        }
    }
}
