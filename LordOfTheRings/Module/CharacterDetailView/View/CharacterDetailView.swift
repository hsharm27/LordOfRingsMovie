//
//  CharacterDetailView.swift
//  LordOfTheRings
//
//  Created by Harsh on 07/08/25.
//

import SwiftUI

struct CharacterDetailView: View {
    @StateObject var viewModel: CharacterDetailViewModel
    
    var body: some View {
        ZStack {
            appBackgroundColor
                .ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 10) {
                    CharacterInfoView(character: viewModel.characters)
                    
                    switch viewModel.state {
                    case .loading:
                        LoadingView(message: "loading_quotes".localized)
                    case .empty:
                        EmptyView(message: "no_quotes_available".localized)
                    case .success(let quotes):
                        if FeatureFlag.isQuoteEnabled {
                            QuotesView(quotes: quotes)
                        }
                    case .failure(let error):
                        if viewModel.showError {
                            ErrorView(errorMessage: error.localized, showError: $viewModel.showError)
                        }
                    }
                    
                }
                .padding()
                NavigationBarView(title: "character_quotes".localized)
            }
        }
    }
}

#Preview {
    CharacterDetailView(viewModel: CharacterDetailViewModel(webService: MockWebService(), characters: Characters(id: "5cd99d4bde30eff6ebccfe9e", name: "Sméagol", wikiURL: "", race: "Hobbit", birth: "Before TA 2430", gender: "Male", death: "", hair: "", height: "", realm: "", spouse: nil)))
}
