//
//  FavouritesListRow.swift
//  IMDB
//
//  Created by Zain Ali on 6/19/22.
//

import Foundation
import SwiftUI

struct FavouritesListRow: View {

    let movie: MovieObject
    
    init(movie: MovieObject) {
        self.movie = movie
    }

    var body: some View {
        VStack{
            HStack {
                AsyncImage(url: URL(string: movie.Poster)) { image in
                    image.resizable()
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 100, height: 100)
                VStack(alignment: .leading){
                    Text(movie.Title)
                    Text(movie.Year)
                    
                    HStack() {
                        ZStack {
                            Image("share")
                                .foregroundColor(.black)
                                .padding(.trailing, 0)
                        }
                        .onTapGesture {
                            let shareActivity = UIActivityViewController(activityItems: [movie.Poster], applicationActivities: nil)
                            if let vc = UIApplication.shared.windows.first?.rootViewController
                            {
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
}
