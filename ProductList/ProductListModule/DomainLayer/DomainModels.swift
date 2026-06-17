//
//  DomainModels.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import Foundation

struct ProductList: Sendable {
    let products: [ListProduct]
    let total, skip, limit: Int
}

struct ListProduct: Sendable, Identifiable, Hashable {
    let id: Int
    let title, description, thumbnail: String
    let price: Double
    
    
    var displayPrice: String {
        String(format: "$%.2f", self.price)
    }
    
    var listThumbnail: URL? { URL(string: self.thumbnail) }
}
