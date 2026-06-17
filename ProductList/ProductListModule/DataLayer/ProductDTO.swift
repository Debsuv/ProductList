//
//  ProductDTO.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import Foundation

// MARK: - Product
struct ProductDTO: Decodable {
    let id: Int
    let title, description, thumbnail: String
    let price: Double
}
