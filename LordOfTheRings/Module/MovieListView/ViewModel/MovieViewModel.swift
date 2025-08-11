//
//  ViewModel.swift
//  Lord of the Rings
//
//  Created by Harsh on 06/08/25.
//

import Foundation
import Combine

import SwiftUICore

/// ViewModel for managing the state of the movie list.
class MoviesViewModel: BaseViewModel<Movie> {
    private let webService: WebServiceProtocol
    
    init(webService: WebServiceProtocol) {
        self.webService = webService
        super.init()
        self.fetchMovies()
    }
    
    /// Fetches a list of movies from the web service.
    func fetchMovies() {
        setLoading()
        webService.request(endPoint: .movie, type: MoviesModel.self, httpMethod: .get)
            .receive(on: DispatchQueue.main) // Ensures downstream runs on main queue)
            .sink(receiveCompletion: { [weak self] completion in
                switch completion {
                case .failure(let error):
                    self?.setError(error.localizedDescription)
                    break
                case .finished:
                    break
                }
            }, receiveValue: { [weak self] movies in
                if movies.movie.isEmpty {
                    self?.setEmpty()
                } else {
                    self?.setSuccess(movies.movie)
                }
            })
            .store(in: &cancellables)
    }
}
