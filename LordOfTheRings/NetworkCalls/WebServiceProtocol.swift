//
//  WebServiceProtocol.swift
//  Lord of the Rings
//
//  Created by Harsh on 06/08/25.
//

import Combine
import Foundation

/// Protocol defining the contract for web service requests.
/// Ensures scalability and testability by abstracting network logic.
protocol WebServiceProtocol {
    /// Performs a network request for a given endpoint and decodable type.
    /// - Parameters:
    ///   - endPoint: The API endpoint to request.
    ///   - type: The expected Decodable type.
    ///   - httpMethod: The HTTP method to use.
    /// - Returns: A publisher emitting the decoded object or an error.
    func request<T: Decodable>(endPoint: EndPoint, type: T.Type, httpMethod: HTTPMethod) -> AnyPublisher<T, Error>
}
