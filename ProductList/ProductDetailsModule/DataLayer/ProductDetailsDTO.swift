//
//  ProductDetailsDTO.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import Foundation

// MARK: - Product
struct ProductDetailDTO: Decodable {
    let id: Int
    let title, description, category: String
    let price, discountPercentage, rating: Double
    let stock: Int
    let tags: [String]?
    let brand, sku: String?
    let weight: Int
    let dimensions: DimensionsDTO
    let warrantyInformation, shippingInformation, availabilityStatus: String
    let reviews: [ReviewDTO]?
    let returnPolicy: String?
    let minimumOrderQuantity: Int?
    let meta: MetaDTO?
    let images: [String]?
    let thumbnail: String
}

// MARK: - Dimensions
struct DimensionsDTO: Decodable {
    let width, height, depth: Double
}

// MARK: - Meta
struct MetaDTO: Decodable {
    let createdAt, updatedAt, barcode, qrCode: String?
}

// MARK: - Review
struct ReviewDTO: Decodable {
    var rating: Int?
    let comment: String?
    let date: String?
    let reviewerName, reviewerEmail: String?
}
