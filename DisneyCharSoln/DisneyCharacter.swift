//
//  DisneyCharacter.swift
//  DisneyCharSoln
//
//  Created by Nick Collins on 4/26/26.
//

import Foundation

struct DisneyCharacter: Codable, Identifiable {
    let id = UUID().uuidString
    var name: String
    var imageUrl: String?
    var films: [String]
    var tvShows: [String]
    var videoGames: [String]
    var parkAttractions: [String]
    var allies: [String]
    var enemies: [String]
    
    enum CodingKeys: CodingKey {
        case name
        case imageUrl
        case films
        case tvShows
        case videoGames
        case parkAttractions
        case allies
        case enemies
    }
}
