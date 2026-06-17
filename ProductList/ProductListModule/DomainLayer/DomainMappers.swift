//
//  DomainMappers.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import Foundation

extension ProductListDTO: DomainRepresentable {
    
    var toDomain: ProductList {
        ProductList(products: self.products.compactMap({ $0.toDomain }), total: self.total, skip: self.skip, limit: self.limit)
    }
}


extension ProductDTO: DomainRepresentable {
    
    var toDomain: ListProduct {
        ListProduct(id: self.id, title: self.title, description: self.description, thumbnail: self.thumbnail, price: self.price)
    }
}
