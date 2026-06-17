//
//  ProductDetailService.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import Foundation

protocol ProductDetailServiceProtocol {
    func fetchProductDetail(_ productID: Int) async throws -> ProductDetail
}

actor ProductDetailService: ProductDetailServiceProtocol {
    private let repository: NetworkRepositoryProtocol
    
    init(repository: NetworkRepositoryProtocol = NetworkRepository.sharedInstance) {
        self.repository = repository
    }
    
    func fetchProductDetail(_ productID: Int) async throws -> ProductDetail {
        let endPoint = ProductDetailEndPoint(productID: productID)
        let dto: ProductDetailDTO = try await repository.perform(endPoint)
        return dto.toDomain
    }
}
