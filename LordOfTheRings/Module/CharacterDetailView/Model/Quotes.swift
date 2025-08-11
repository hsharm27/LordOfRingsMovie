//
//  Quotes.swift
//  LordOfTheRings
//
//  Created by Harsh on 07/08/25.
//

import Foundation

struct QuoteModel: Codable {
    let quotes: [Quotes]
    enum CodingKeys: String, CodingKey {
        case quotes = "docs"
    }
}

struct Quotes: Identifiable, Codable {
    let id: String
    let dialog: String
    let movie: String
    let character: String
    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case dialog, character, movie

    }
}
