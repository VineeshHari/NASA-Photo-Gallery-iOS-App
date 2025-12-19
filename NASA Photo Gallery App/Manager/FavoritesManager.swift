//
//  FavoritesManager.swift
//  NASA Photo Gallery App
//
//  Created by ViNEESH HS on 19/12/25.
//

import Foundation

final class FavoritesManager {
    static let shared = FavoritesManager()
    private let key = "favorite_apods"

    func toggle(_ apod: APOD) {
        var items = load()
        if let index = items.firstIndex(of: apod) {
            items.remove(at: index)
        } else {
            items.append(apod)
        }
        if let data = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    func load() -> [APOD] {
        guard let data = UserDefaults.standard.data(forKey: key) else { return [] }
        return (try? JSONDecoder().decode([APOD].self, from: data)) ?? []
    }
}
