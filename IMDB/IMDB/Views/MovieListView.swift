//
//  MovieListView.swift
//  IMDB
//
//  Created by Zain Ali on 6/19/22.
//

import SwiftUI

struct MovieListView : View {
    @ObservedObject var viewModel: MovieListViewModel = MovieListViewModel()
    
    var body: some View {
        NavigationView{
            List{
                ForEach(viewModel.movies){ movie in
                    MovieListViewRow(movie: movie)
                }
            }
            .navigationBarTitle("Movies")
            .listStyle(GroupedListStyle())
            .toolbar(content: {
                VStack {
                    NavigationLink(destination: FavouriteMoviesView()) {
                        Text("Favourites")
                    }
                }
            })
        }
    }
}

#if DEBUG
struct MovieListView_Previews : PreviewProvider {
    static var previews: some View {
        MovieListView(viewModel: .init())
    }
}
#endif
