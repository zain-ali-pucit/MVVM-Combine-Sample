//
//  MovieListViewRow.swift
//  IMDB
//
//  Created by Zain Ali on 6/19/22.
//

import Foundation
import SwiftUI
import RealmSwift

struct MovieListViewRow: View {

    let movie: MovieModel
    
    init(movie: MovieModel) {
        self.movie = movie
    }

    var body: some View {
        VStack
        {
            HStack {
                AsyncImage(url: URL(string: movie.Poster)) { image in
                    image.resizable()
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 100, height: 100)
                VStack (alignment: .leading){
                    Text(movie.Title)
                    Text(movie.Year)
                    
                    HStack() {
                        
                        ZStack {
                            Image("add-fav")
                                .foregroundColor(.black)
                                .padding(.trailing, 0)
                        }
                        .onTapGesture {
                            addToFavourites(movie: self.movie)
                        }
                        
                        ZStack {
                            Image("share")
                                .foregroundColor(.black)
                                .padding(.trailing, 0)
                        }
                        .onTapGesture {
                            let shareActivity = UIActivityViewController(activityItems: [movie.Poster], applicationActivities: nil)
                            if let vc = UIApplication.shared.windows.first?.rootViewController{
                                shareActivity.popoverPresentationController?.sourceView = vc.view
                                shareActivity.popoverPresentationController?.sourceRect = CGRect(x: UIScreen.main.bounds.width / 2, y: UIScreen.main.bounds.height, width: 0, height: 0)
                                shareActivity.popoverPresentationController?.permittedArrowDirections = UIPopoverArrowDirection.down
                                vc.present(shareActivity, animated: true, completion: nil)
                            }
                        }
                    }
                }
                
            }
        }
    }
    
    func addToFavourites(movie: MovieModel)
    {
        do {
          let realm = try Realm()

          let movieObj = MovieObject()
            movieObj.id = UUID().hashValue
            movieObj.imdbID = movie.imdbID
            movieObj.Title = movie.Title
            movieObj.Poster = movie.Poster
            movieObj.Year = movie.Year
            
            try realm.write {
              realm.add(movieObj)
            }
        } catch let error {
          print(error.localizedDescription)
        }
    }
}

#if DEBUG
struct MovieListViewRow_Previews: PreviewProvider {
    static var previews: some View {
        MovieListViewRow(movie: MovieModel(imdbID: "Test", Title: "Movie", Poster: "", Year: "2000"))
    }
}
#endif
