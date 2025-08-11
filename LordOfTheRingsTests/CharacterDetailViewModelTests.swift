//
//  CharacterDetailViewModelTests.swift
//  LordOfTheRingsTests
//
//  Created by Harsh on 07/08/25.
//

import XCTest
import Combine
@testable import LordOfTheRings

class CharacterDetailViewModelTests: XCTestCase {
    var viewModel: CharacterDetailViewModel!
    var mockWebService: MockWebService!
    var character: Characters!
    var cancellables: Set<AnyCancellable> = []

    override func setUp() {
        super.setUp()
        mockWebService = MockWebService()
        character = Characters(id: "5cd99d4bde30eff6ebccfc07", name: "Test Character", wikiURL: "", race: "", birth: "", gender: "", death: "", hair: "", height: "", realm: "", spouse: "")
        viewModel = CharacterDetailViewModel(webService: mockWebService, characters: character)
    }
    
    override func tearDown() {
        super.tearDown()
        mockWebService = nil
        character = nil
        viewModel = nil
        cancellables.removeAll()
    }

    func testFetchQuotesSuccess() {
        let expectation = self.expectation(description: "Quotes fetched")
        viewModel.$state.dropFirst().sink { state in
            if case .success(let quotes) = state {
                XCTAssertFalse(quotes.isEmpty)
                expectation.fulfill()
            }
        }.store(in: &cancellables)
        viewModel.fetchQuotes(for: "5cd99d4bde30eff6ebccfc07")
        waitForExpectations(timeout: 2)
    }

    func testFetchQuotesError() {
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
