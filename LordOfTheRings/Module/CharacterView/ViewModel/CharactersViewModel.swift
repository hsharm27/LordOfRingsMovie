//
//  DetailsViewModel.swift
//  LordOfTheRings
//
//  Created by Harsh on 06/08/25.
//

import Foundation
import Combine


import Foundation
import Combine

/// `CharactersViewModel` is a ViewModel class responsible for managing the state and fetching character data related to a specific movie.
class CharactersViewModel:  BaseViewModel<Characters> {
    @Published var charactersModel: CharactersModel?
    let movie: Movie
    
    private let webService: WebServiceProtocol
    
    init(webService: WebServiceProtocol, movie: Movie) {
        self.webService = webService
        self.movie = movie
        super.init()
        self.fetchCharactersForMovieQuotes(movieID: movie.id)
    }
    
    /// This method fetches quotes for the specified movie ID, then retrieves characters associated with those quotes.
    /// - Parameter movieID: The ID of the movie for which to fetch characters.
    func fetchCharactersForMovieQuotes(movieID: String) {
            setLoading()
            fetchQuotes(for: movieID)
                .flatMap { [weak self] quotes in
                    self?.fetchCharacters(for: quotes) ?? Just([]).setFailureType(to: Error.self).eraseToAnyPublisher()
                }
                .receive(on: DispatchQueue.main)
                .sink(receiveCompletion: { [weak self] completion in
                    switch completion {
                    case .failure(let error):
                        self?.setError(error.localizedDescription)
                    case .finished:
                        break
                    }
                }, receiveValue: { [weak self] characters in
                    if characters.isEmpty {
                        self?.setEmpty()
                    } else {
                        self?.setSuccess(characters)
                    }
                })
                .store(in: &cancellables)
        }

        /// Fetches quotes for the specified movie ID.
        /// - Parameter movieID: The ID of the movie for which to fetch quotes.
        private func fetchQuotes(for movieID: String) -> AnyPublisher<[Quotes], Error> {
            webService.request(endPoint: .quote, type: QuoteModel.self, httpMethod: .get)
                .map { $0.quotes.filter { $0.movie == movieID } }
                .eraseToAnyPublisher()
        }

        /// Fetches characters associated with the given quotes.
        /// - Parameter quotes: An array of `Quotes` objects for which to fetch characters.     
        private func fetchCharacters(for quotes: [Quotes]) -> AnyPublisher<[Characters], Error> {
            // Explain below code
            let characterIDs = Set(quotes.map { $0.character })
            return webService.request(endPoint: .characters, type: CharactersModel.self, httpMethod: .get)
                .map { $0.characters.filter { characterIDs.contains($0.id) } }
                .eraseToAnyPublisher()
        }
    }

