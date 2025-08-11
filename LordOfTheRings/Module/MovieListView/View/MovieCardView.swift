//
//  Untitled.swift
//  LordOfTheRings
//
//  Created by Harsh on 07/08/25.
//

import SwiftUI

struct MovieCardView: View {
    let movie: Movie
    var body: some View {
        HStack {
            GradientView(title: movie.name, subtitles: [], gradientColors: movieCardColor, alignment: .center)
        }
    }
}

#Preview {
    MovieCardView(movie: Movie(id: "5cd99d4bde30eff6ebccfe9e", name: "Test"))
}
