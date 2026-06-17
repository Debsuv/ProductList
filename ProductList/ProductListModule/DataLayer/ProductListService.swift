//
//  ProductListService.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import Foundation

protocol ProductListServiceProtocol {
    func fetchProductList(_ arg: ProductPagination) async throws -> ProductList
}

actor ProductListService: ProductListServiceProtocol {
    
    private let repository: NetworkRepositoryProtocol
    private var runningRequests: [URLRequest: Task<ProductList, Error>] = [URLRequest: Task<ProductList, Error>]()

    init(repository: NetworkRepositoryProtocol = NetworkRepository.sharedInstance) {
        self.repository = repository
    }
    
    func fetchProductList(_ arg: ProductPagination) async throws -> ProductList {
        let endPoint = ProductListEndPoint(pagination: arg)
        
        guard let apiRequest = endPoint.apiRequest else { throw NetworkErrors.invalidAPI }
        
        if let task = runningRequests[apiRequest] {
            debugPrint("We are calling duplicate API's hence this will be called ")
            return try await task.value
        }
        
        let task = Task<ProductList, Error> {
            defer {
                runningRequests[apiRequest] = nil
            }
            
            let dto: ProductListDTO = try await self.repository.perform(endPoint)
            return dto.toDomain
        }
        
        runningRequests[apiRequest] = task
        
        return try await task.value
    }
}

