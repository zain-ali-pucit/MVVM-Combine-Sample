//
//  MovieListViewModel.swift
//  IMDB
//
//  Created by Zain Ali on 6/19/22.
//

import Foundation
import SwiftUI
import Combine

final class MovieListViewModel: ObservableObject {
    
    // MARK: Input
    @Published var searchText: String = "horror"

    // MARK: Output
    @Published var movies:[MovieModel] = []

    private lazy var moviesPublisher: AnyPublisher<[MovieModel], Never> = {
        $searchText
          .flatMap { searchText -> AnyPublisher<[MovieModel], Never> in
              APIService.shared.getMovies(searchText: "horror")
          }
          .receive(on: DispatchQueue.main, options: nil)
          .eraseToAnyPublisher()
    }()

    init() {
        moviesPublisher.assign(to: &$movies)
    }
}

