//
//  MoviesCharactersModel.swift
//  Lord of the Rings
//
//  Created by Harsh on 06/08/25.
//

import Foundation

import Foundation

// MARK: - CharactersModel
struct CharactersModel: Codable {
    let characters: [Characters]
    let total, limit, offset, page: Int
    let pages: Int
    
    enum CodingKeys: String, CodingKey {
           case characters = "docs"
           case total, limit, offset, page, pages
       }
}

// MARK: - Characters
struct Characters: Codable, Identifiable, Equatable {
    let id, name: String
    let wikiURL: String?
    let race, birth, gender, death: String?
    let hair: String?
    let height: String?
    let realm, spouse: String?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case name
        case wikiURL = "wikiUrl"
        case race, birth, gender, death, hair, height, realm, spouse
    }
}

