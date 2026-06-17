//
//  ViewState.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import Foundation

enum ProductListViewState: Equatable {
    case idle(Int)
    case isLoading
    case error(String)
    
    static func == (lhs: ProductListViewState, rhs: ProductListViewState) -> Bool {
        switch (lhs, rhs) {
        case (.isLoading, .isLoading):
            return true
        case (.idle(let lhsValue), .idle(let rhsValue)):
            return lhsValue == rhsValue
        case (.error(let lhsValue), .error(let rhsValue)):
            return lhsValue == rhsValue
        default:
            return false
        }
    }
}
