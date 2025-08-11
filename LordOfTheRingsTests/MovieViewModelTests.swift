//
//  testcases.swift
//  LordOfTheRingsTests
//
//  Created by Harsh on 06/08/25.
//

import XCTest
import Combine
@testable import LordOfTheRings

class MoviesViewModelTests: XCTestCase {
    var viewModel: MoviesViewModel!
    var mockWebService: MockWebService!
    var cancellables: Set<AnyCancellable> = []

    override func setUp() {
        super.setUp()
        mockWebService = MockWebService()
        viewModel = MoviesViewModel(webService: mockWebService)
    }
    
    override func tearDown() {
        super.tearDown()
        mockWebService = nil
        viewModel = nil
        cancellables.removeAll()
    }
    
    func testFetchMoviesSuccess() {
        let expectation = self.expectation(description: "Movies fetched")
        viewModel.$state
            .dropFirst()
            .sink { state in
                if case .success(let movies) = state {
                    XCTAssertFalse(movies.isEmpty)
                    expectation.fulfill()
                }
            }.store(in: &cancellables)
        waitForExpectations(timeout: 2)
    }

    func testFetchMoviesError() {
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
