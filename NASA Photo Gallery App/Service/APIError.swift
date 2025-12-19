//
//  APIError.swift
//  NASA Photo Gallery App
//
//  Created by ViNEESH HS on 19/12/25.
//

import Foundation

enum APIError: LocalizedError {
    case invalidURL
    case network
    case invalidResponse
    case invalidDate
    case missingMedia

    var errorDescription: String? {
        switch self {
        case .invalidURL: return "Invalid API URL."
        case .network: return "Network error. Please try again."
        case .invalidResponse: return "Invalid server response."
        case .invalidDate: return "Invalid date selected."
        case .missingMedia: return "Media not available."
        }
    }
}
