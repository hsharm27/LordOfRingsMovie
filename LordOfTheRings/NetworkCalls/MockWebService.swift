//
//  MockWebService.swift
//  LordOfTheRings
//
//  Created by Harsh on 04/08/25.
//

import Foundation
import Combine

enum MockWebServiceError: LocalizedError {
    case unsupportedType

    var errorDescription: String? {
        switch self {
        case .unsupportedType:
            return "Unsupported mock response type"
        }
    }
}

class ErrorMockWebService: MockWebService {
    override func request<T: Decodable>(endPoint: EndPoint, type: T.Type, httpMethod: HTTPMethod) -> AnyPublisher<T, Error> {
        return Fail(error: MockWebServiceError.unsupportedType).eraseToAnyPublisher()
    }
}

class MockWebService: WebServiceProtocol {
    var result: Result<Data, Error>!

    func request<T: Decodable>(endPoint: EndPoint, type: T.Type, httpMethod: HTTPMethod) -> AnyPublisher<T, Error> {
        switch T.self {
        case is MoviesModel.Type:
            return loadMockJSONFile("movie", type: T.self)
        case is CharactersModel.Type:
            return loadMockJSONFile("characters", type: T.self)
        case is QuoteModel.Type:
            return loadMockJSONFile("quote", type: T.self)
        default:
            return Fail(error: MockWebServiceError.unsupportedType)
                .eraseToAnyPublisher()
    }
        }
    
    
    func loadMockJSONFile<T: Decodable>(_ filename: String, type: T.Type) -> AnyPublisher<T, Error> {
        Future<T, Error> { promise in
            DispatchQueue.global().async {
                do {
                    guard let url = Bundle(for: MockWebService.self).url(forResource: filename, withExtension: "json") else {
                        throw NSError(domain: "FileError", code: 2, userInfo: [NSLocalizedDescriptionKey: "File not found"])
                    }
                    let data = try Data(contentsOf: url)
                    let decoder = JSONDecoder()
                    let decoded = try decoder.decode(T.self, from: data)
                    promise(.success(decoded))
                } catch {
                    promise(.failure(error))
                }
            }
        }
        .eraseToAnyPublisher()
    }
}
