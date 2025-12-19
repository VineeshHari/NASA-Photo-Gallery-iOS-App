//
//  ImageCache 2.swift
//  NASA Photo Gallery App
//
//  Created by ViNEESH HS on 19/12/25.
//


import UIKit

final class ImageCache {
    static let shared = NSCache<NSURL, UIImage>()
}
