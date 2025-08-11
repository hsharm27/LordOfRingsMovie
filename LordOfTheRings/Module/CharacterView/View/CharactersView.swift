//
//  MoviesDetailsView.swift
//  Lord of the Rings
//
//  Created by Harsh on 06/08/25.
//

import SwiftUI

struct CharactersView: View {
    @StateObject var viewModel: CharactersViewModel
    
    var body: some View {
        ZStack {
            appBackgroundColor
                .ignoresSafeArea()
            VStack {
                switch viewModel.state {
                case .loading:
                    LoadingView(message: "loading_characters".localized)
                case .empty:
                    EmptyView(message: "no_characters".localized)
                case .success(let characters):
                    ScrollView {
                        LazyVStack(spacing: 15) {
                            ForEach(characters) { character in
                                NavigationLink(
                                    // For Actual API call will pass WebService() in Dependency Injection
                                    destination:CharacterDetailView(viewModel:CharacterDetailViewModel(webService: MockWebService(), characters: character))) {
                                        CharacterCardView(characterName: character.name, characterGender: character.gender, characterBirth: character.birth)
                                    }
                            }
                        }
                    }
                    .padding()
                    .ignoresSafeArea(.container, edges: .bottom)
                case .failure(let error):
                    if viewModel.showError {
                        ErrorView(errorMessage: error.localized, showError: $viewModel.showError)
                    }
                }
                NavigationBarView(title: viewModel.movie.name)
            }
            .ignoresSafeArea(edges: .bottom)
        }
    }
}

#Preview {
    CharactersView(viewModel: CharactersViewModel(webService: MockWebService(), movie: Movie(id: "5cd95395de30eff6ebccde5d", name: "Test")))
}
