//
//  ProductListDTO.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import Foundation
// MARK: - Welcome
struct ProductListDTO: Decodable {
    let products: [ProductDTO]
    let total, skip, limit: Int
}
