//
//  FavouriteMoviesView.swift
//  IMDB
//
//  Created by Zain Ali on 6/19/22.
//

import SwiftUI
import RealmSwift

struct FavouriteMoviesView: View {
    let movies = try! Realm().objects(MovieObject.self)
    
    var body: some View {
        NavigationView{
            List{
                ForEach(movies){ movie in
                    FavouritesListRow(movie: movie)
                }
            }
            .navigationBarTitle("Favourite Movies")
            .listStyle(GroupedListStyle())
        }
    }
}
