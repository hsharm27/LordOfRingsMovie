//
//  APIURls.swift
//  LordOfTheRings
//
//  Created by Harsh on 06/08/25.
// create a struct to hold the API URLs for the Lord of the Rings app
//  This struct will contain the base URL and any other endpoints needed for the app's web services.
import Foundation

struct APIManager {
    // Base URL for the API
    static let baseURL = "https://e21a086a-4f08-425a-b99c-a9bbe7539a40.mock.pstmn.io/v2/"
    
    static func url(for endpoint: EndPoint) -> URL? {
        return URL(string: baseURL + endpoint.rawValue)
    }
}

// API endpoint
enum EndPoint: String {
    case characters = "characters"
    case movie = "movie"
    case quote = "quote"
}

//... API Request type
enum HTTPMethod: String {
    case get = "GET"
}

//... Error code
enum NetworkError: Int, Error {
    
    case badRequest = 400
    case unAuthorized = 401
    case internalServerError = 500
    case noInternetConnection = -1009
    case unknown
    case invalidURL
    case responseError
}


//... Error description
extension NetworkError: LocalizedError {
    var errorDescription: String? {
        switch self {
        case .badRequest:
            return "badRequest".localized
        case .unAuthorized:
            return "unAuthorized".localized
        case .internalServerError:
            return "internal_server_error".localized
        case .noInternetConnection:
            return "no_internet_connection".localized
        case .invalidURL:
            return "invalid_URL".localized
        case .responseError:
            return "unexpected_status_code".localized
        case .unknown:
            return "unknown_error".localized
        }
    }
}



