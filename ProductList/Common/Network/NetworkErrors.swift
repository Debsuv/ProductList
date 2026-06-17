//
//  NetworkErrors.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import Foundation
enum NetworkErrors: LocalizedError {
    case invalidAPI
    case decodingError
    
    var errorDescription: String? {
        switch self {
        case .invalidAPI:
            return "Invalid URL"
        case .decodingError:
            return "Decoding Error"
        }
    }
}
