//
//  Webservices.swift
//  Lord of the Rings
//
//  Created by Harsh on 06/08/25.
//

import Foundation
import Combine

/// WebServices is responsible for performing network requests.
/// Implements WebServiceProtocol for scalability and testability.
/// Uses Combine for asynchronous operations.
class WebServices:WebServiceProtocol {

    /// Performs a network request for a given endpoint and decodable type.
        /// - Parameters:
        ///   - endPoint: The API endpoint to request.
        ///   - type: The expected Decodable type.
        ///   - httpMethod: The HTTP method to use (e.g., GET, POST).
        /// - Returns: A publisher emitting the decoded object or an error.
    func request<T: Decodable>(endPoint: EndPoint, type: T.Type, httpMethod: HTTPMethod) -> AnyPublisher<T, Error> {
        // Construct the URL from the endpoint
        guard let url = APIManager.url(for: endPoint) else {
                return Fail(error: NetworkError.invalidURL).eraseToAnyPublisher()
            }
        
        // Create and configure the URLRequest
        var request = URLRequest(url: url)
        request.httpMethod = httpMethod.rawValue

        // Perform the network request using Combine
            return URLSession.shared.dataTaskPublisher(for: request)
                .tryMap { output in
                    // Validate HTTP response
                    guard let response = output.response as? HTTPURLResponse else {
                        throw NetworkError.responseError
                    }
                    switch response.statusCode {
                    case 200...299:
                        return output.data
                    case 400:
                        throw NetworkError.badRequest
                    case 401:
                        throw NetworkError.unAuthorized
                    case 500:
                        throw NetworkError.internalServerError
                    default:
                        throw NetworkError.unknown
                    }
                }
        // Decode the data into the expected type
                .decode(type: T.self, decoder: JSONDecoder())
        // Map specific errors to custom NetworkError
                .mapError { error in
                    if let urlError = error as? URLError, urlError.code == .notConnectedToInternet {
                        return NetworkError.noInternetConnection
                    }
                    return error
                }
                .eraseToAnyPublisher()
        }
}
