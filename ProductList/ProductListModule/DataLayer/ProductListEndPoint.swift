//
//  ProductEndPoint.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import Foundation

struct ProductPagination {
    var limit: Int
    var skip: Int
    
    var urlQueryItems: [URLQueryItem] {
        return [
        URLQueryItem(name: "limit", value: "\(limit)"),
        URLQueryItem(name: "skip", value: "\(skip)")
        ]
    }
}


struct ProductListEndPoint: Endpoint {
    
    var pagination: ProductPagination
    
    init(pagination: ProductPagination) {
        self.pagination = pagination
    }
    
    var apiRequest: URLRequest? {
        var components = URLComponents()
        components.scheme = "https"
        components.host = "dummyjson.com"
        components.path = "/products"
        components.queryItems = pagination.urlQueryItems
        
        guard let url = components.url else { return nil }
        
        return URLRequest(url: url)
    }
}
