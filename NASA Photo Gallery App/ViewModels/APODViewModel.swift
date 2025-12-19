//
//  APODViewModel.swift
//  NASA Photo Gallery App
//
//  Created by ViNEESH HS on 19/12/25.
//

import Foundation

@MainActor
final class APODViewModel {
    private(set) var apod: APOD?
    var isLoading = false
    
    func load(date: Date?) async throws {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"

        let minDate = formatter.date(from: "1995-06-16")!
        if let date, (date < minDate || date > Date()) {
            throw APIError.invalidDate
        }

        isLoading = true
        defer { isLoading = false }

        let dateString = date.map { formatter.string(from: $0) }
        let result = try await APIService.shared.fetchAPOD(date: dateString)

        guard !result.url.isEmpty else { throw APIError.missingMedia }
        apod = result
    }
}
