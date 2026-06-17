//
//  NetworkRepository.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import Foundation

protocol Endpoint {
    var apiRequest: URLRequest? { get }
}

protocol NetworkRepositoryProtocol {
    func perform<T: Decodable>(_ request: Endpoint) async throws -> T
}

actor NetworkRepository: NetworkRepositoryProtocol {
    
    static let sharedInstance: NetworkRepositoryProtocol = NetworkRepository()

    private let urlSession: URLSession
    
    private init(_ urlSession: URLSession = .shared) {
        self.urlSession = urlSession
    }
    
    func perform<T: Decodable>(_ request: Endpoint) async throws -> T {
        guard let urlRequest = request.apiRequest else { throw NetworkErrors.invalidAPI }
        
        let (data, _) = try await urlSession.data(for: urlRequest)
        
        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw NetworkErrors.decodingError
        }
    }
}
