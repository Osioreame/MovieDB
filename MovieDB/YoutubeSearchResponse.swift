//
//  YoutubeSearchResponse.swift
//  MovieDB
//
//  Created by Osioreame Ikiebe on 2026-01-27.
//

import Foundation

struct YoutubeSearchResponse: Codable {
    let items: [ItemProperties]?
}

struct ItemProperties: Codable {
    let id: IdProperties?
}

struct IdProperties: Codable {
    let videoId: String?
    
}
