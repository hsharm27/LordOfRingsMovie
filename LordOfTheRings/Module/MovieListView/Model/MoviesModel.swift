//
//  MoviesModel.swift
//  Lord of the Rings
//
//  Created by Harsh on 06/08/25.
//

import Foundation


// MARK: - MovieResponse
struct MoviesModel: Codable {
    let movie: [Movie]
    let total, limit, offset, page: Int
    let pages: Int
    
    enum CodingKeys: String, CodingKey {
           case movie = "docs"
           case total, limit, offset, page, pages
       }
}

// MARK: - Doc
struct Movie: Codable, Identifiable, Equatable {
    let id, name: String

    enum CodingKeys: String, CodingKey {
    case id = "_id"
    case name
    }
}

