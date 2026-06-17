//
//  ProductDetailEndPoint.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import Foundation

struct ProductDetailEndPoint: Endpoint {
    private let productID: Int
    init(productID: Int) {
        self.productID = productID
    }
    
    var apiRequest: URLRequest? {
        var components = URLComponents()
        components.scheme = "https"
        components.host = "dummyjson.com"
        components.path = "/products/\(productID)"
        
        guard let url = components.url else { return nil }
        
        return URLRequest(url: url)
    }
}
