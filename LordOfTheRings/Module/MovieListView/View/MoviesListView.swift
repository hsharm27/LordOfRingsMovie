//
//  ContentView.swift
//  Lord of the Rings
//
//  Created by Harsh on 06/08/25.

import SwiftUI

struct MoviesListView: View {
    @StateObject var viewModel: MoviesViewModel
    
    var body: some View {
        NavigationStack {
            ZStack {
                appBackgroundColor
                .ignoresSafeArea()
                VStack {
                    switch viewModel.state {
                    case .loading:
                        LoadingView(message: "loading_movies".localized)
                    case .empty:
                        EmptyView(message: "no_movies_available".localized)
                    case .success(let movies):
                        ScrollView {
                            LazyVStack(spacing: 15) {
                                ForEach(movies) { movie in
                                    // Actual API call will pass WebService() in Dependency Injection
                                    NavigationLink(destination: CharactersView(viewModel: CharactersViewModel(webService: MockWebService(), movie: movie))) {
                                        MovieCardView(movie: movie)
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
                }
                .navigationBarTitle("movies_title".localized, displayMode: .inline)
            }
        }
    }
}

#Preview {
    MoviesListView(viewModel: MoviesViewModel(webService: MockWebService()))
}
