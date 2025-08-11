//
//  CharactersViewModelTests.swift
//  LordOfTheRingsTests
//
//  Created by Harsh on 07/08/25.
//

import XCTest
import Combine
@testable import LordOfTheRings

class CharactersViewModelTests: XCTestCase {
    var viewModel: CharactersViewModel!
    var mockWebService: MockWebService!
    var movie: Movie!
    var cancellables: Set<AnyCancellable> = []

    override func setUp() {
        super.setUp()
        mockWebService = MockWebService()
        movie = Movie(id: "5cd95395de30eff6ebccde5b", name: "Test Movie")
        viewModel = CharactersViewModel(webService: mockWebService, movie: movie)
    }
    
    override func tearDown() {
        super.tearDown()
        mockWebService = nil
        viewModel = nil
        cancellables.removeAll()
    }

    func testFetchCharactersSuccess() {
        let expectation = self.expectation(description: "Characters fetched")
        viewModel.$state.dropFirst().sink { state in
            if case .success(let characters) = state {
                XCTAssertFalse(characters.isEmpty)
                expectation.fulfill()
            }
        }.store(in: &cancellables)
        viewModel.fetchCharactersForMovieQuotes(movieID: movie.id)
        waitForExpectations(timeout: 2)
    }
    
    func testFetchCharactersError() {
                let viewModel = MoviesViewModel(webService: ErrorMockWebService())
                let expectation = self.expectation(description: "Movies error")
                viewModel.$state.dropFirst().sink { state in
                    if case .failure(let message) = state {
                        XCTAssertNotNil(message)
                        expectation.fulfill()
                    }
                }.store(in: &cancellables)
                waitForExpectations(timeout: 2)
            }
    }
