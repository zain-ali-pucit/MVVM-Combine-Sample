//
//  IMDBApp.swift
//  IMDB
//
//  Created by Zain Ali on 6/19/22.
//

import SwiftUI

@main
struct IMDBApp: App {
    
    let viewModel = MovieListViewModel()
    
    var body: some Scene {
        WindowGroup {
            MovieListView(viewModel: viewModel)
        }
    }
}
