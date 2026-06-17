//
//  ProductDetailViewState.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 23/05/26.
//

import Foundation

enum ProductDetailViewState: Equatable {
    case idle(ProductDetail)
    case isLoading
    case error(String)
    
    static func == (lhs: ProductDetailViewState, rhs: ProductDetailViewState) -> Bool {
        switch (lhs, rhs) {
        case (.isLoading, .isLoading):
            return true
        case (.idle(let lhsValue), .idle(let rhsValue)):
            return lhsValue.id == rhsValue.id
        case (.error(let lhsValue), .error(let rhsValue)):
            return lhsValue == rhsValue
        default:
            return false
        }
    }
}
