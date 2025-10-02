//
//  APIService.swift
//  IMDB
//
//  Created by Zain Ali on 6/19/22.
//

import Foundation
import Combine

class APIService {
    
    static let shared = APIService()
    
    func getMovies(searchText: String) -> AnyPublisher<[MovieModel], Never> {
        
        let apiURL: URL = URL(string: "\(Constants.BASE_URL)&s=\(searchText)")!
        print(apiURL)
        return URLSession.shared.dataTaskPublisher(for: apiURL)
          .map(\.data)
          .decode(type: RootModel.self, decoder: JSONDecoder())
          .map(\.Search)
          .replaceError(with: [])
          .eraseToAnyPublisher()
      }
}
