//
//  Untitled.swift
//  LordOfTheRings
//
//  Created by Harsh on 06/08/25.
//

import Foundation
import Combine

/// ViewModel for displaying character details and quotes
/// This ViewModel fetches quotes for a specific character and manages the state of the view.
class CharacterDetailViewModel:  BaseViewModel<Quotes> {
    @Published var quoteModel: QuoteModel?
    let characters: Characters
    
    private let webService: WebServiceProtocol
    
    init(webService: WebServiceProtocol, characters:Characters) {
        self.webService = webService
        self.characters = characters
        super.init()
        self.fetchQuotes(for: characters.id)
    }
    
    /// documentation: Fetches quotes for a specific character ID
    /// This method sets the view state to loading, fetches quotes from the web service,
    /// filters them by the character ID, and updates the view state accordingly.
    /// - Parameter characterID: The ID of the character for which to fetch quotes. 
    func fetchQuotes(for characterID: String) {
        print(characterID)
        
          setLoading()
          webService.request(endPoint: .quote, type: QuoteModel.self, httpMethod: .get)
              .receive(on: DispatchQueue.main)
              .map { $0.quotes.filter { $0.character == characterID } }
              .sink(receiveCompletion: { [weak self] completion in
                  switch completion {
                  case .failure(let error):
                      self?.setError(error.localizedDescription)
                  case .finished:
                      break
                  }
              }, receiveValue: { [weak self] filteredQuotes in
                  print(filteredQuotes)
                  if filteredQuotes.isEmpty {
                      self?.setEmpty()
                  } else {
                      self?.setSuccess(filteredQuotes)
                  }
              })
              .store(in: &cancellables)
      }
}
