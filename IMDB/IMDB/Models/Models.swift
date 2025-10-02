//
//  Models.swift
//  IMDB
//
//  Created by Zain Ali on 6/19/22.
//

import Foundation
import RealmSwift

struct RootModel: Codable {
    var Search: [MovieModel]
    
    enum CodingKeys: String, CodingKey {
        case Search 
    }
}

struct MovieModel: Codable, Identifiable {
    var id = UUID()
    var imdbID: String
    var Title: String
    var Poster: String
    var Year: String
    
    enum CodingKeys: String, CodingKey {
        case imdbID = "imdbID"
        case Title = "Title"
        case Poster = "Poster"
        case Year = "Year"
    }
}

class MovieObject: Object, Identifiable {

    @objc dynamic var id = 0
    @objc dynamic var imdbID = ""
    @objc dynamic var Title = ""
    @objc dynamic var Poster = ""
    @objc dynamic var Year = ""

    override static func primaryKey() -> String? {
        "id"
    }
}
