//
//  Title.swift
//  MovieDB
//
//  Created by Osioreame Ikiebe on 2026-01-10.
//

import SwiftData

struct TMDBAPIObject: Decodable {
    var results: [Title] = []
}

@Model //converts Swift class to a stored model
class Title: Decodable, Identifiable, Hashable {
    @Attribute(.unique) var id: Int? //prevents duplicates of titles with same id
    var title: String?
    var name: String?
    var overview: String?
    var posterPath: String?
    
    init(id: Int? = nil, title: String? = nil, name: String? = nil, overview: String? = nil, posterPath: String? = nil) {
        self.id = id
        self.title = title
        self.name = name
        self.overview = overview
        self.posterPath = posterPath
    }
    
    enum CodingKeys: CodingKey {
        case id
        case title
        case name
        case overview
        case posterPath
    }
    
    required init(from decoder: any Decoder) throws {
        //create a container to access json data using keys adn codingkeys
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(Int.self, forKey: .id)
        title = try container.decodeIfPresent(String.self, forKey: .title)
        name = try container.decodeIfPresent(String.self, forKey: .name)
        overview = try container.decodeIfPresent(String.self, forKey: .overview)
        posterPath = try container.decodeIfPresent(String.self, forKey: .posterPath)
    }
    
    static var previewTitles = [
        Title(id: 1, title: "They cloned Tyrone", name: "They cloned Tyrone", overview: "They cloning ppl out here", posterPath: Constants.testTitleURL),
        Title(id: 2, title: "Pearl", name: "Pearl", overview: "A movie about Pearl", posterPath: Constants.testTitleURL2),
        Title(id: 3, title: "Thunderbolts", name: "Thunderbolts", overview: "A movie about the Thunderbolts", posterPath: Constants.testTitleURL3)
    ]
}
