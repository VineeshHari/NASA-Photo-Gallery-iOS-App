//
//  APOD.swift
//  NASA Photo Gallery App
//
//  Created by ViNEESH HS on 19/12/25.
//

import Foundation

struct APOD: Codable, Equatable {
    let title: String
    let explanation: String
    let date: String
    let mediaType: String
    let url: String
    let hdurl: String?
    let copyright: String?

    enum CodingKeys: String, CodingKey {
        case title
        case explanation
        case date
        case url
        case hdurl
        case copyright
        case mediaType = "media_type"
    }
}
