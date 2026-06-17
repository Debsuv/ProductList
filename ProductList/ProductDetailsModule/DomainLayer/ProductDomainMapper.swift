//
//  ProductDomainMapper.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import Foundation

extension ProductDetailDTO {
    
    var toDomain: ProductDetail {
        var productImages = self.images ?? [""]
        productImages.append(self.thumbnail)
        return ProductDetail(id: self.id,
                      title: self.title,
                      description: self.description,
                      category: self.category,
                      price: self.price,
                      discountPercentage: self.discountPercentage,
                      rating: self.rating,
                      stock: self.stock,
                      tags: self.tags,
                      brand: self.brand,
                      sku: self.sku,
                      weight: self.weight,
                      dimensions: self.dimensions.toDomain,
                      warrantyInformation: self.warrantyInformation,
                      shippingInformation: self.shippingInformation,
                      availabilityStatus: self.availabilityStatus,
                      reviews: self.reviews?.map({ $0.toDomain }),
                      returnPolicy: self.returnPolicy,
                      minimumOrderQuantity: self.minimumOrderQuantity,
                      meta: self.meta?.toDomain,
                      images: productImages)
    }
}

extension DimensionsDTO: DomainRepresentable {
    
    var toDomain: Dimensions {
        Dimensions(width: self.width, height: self.height, depth: self.depth)
    }
}


extension ReviewDTO: DomainRepresentable {
    
    var toDomain: Review {
        Review(comment: self.comment, date: self.date, reviewerName: self.reviewerName, reviewerEmail: self.reviewerEmail)
    }
}

extension MetaDTO: DomainRepresentable {
    
    var toDomain: Meta {
        Meta(createdAt: self.createdAt, updatedAt: self.updatedAt, barcode: self.barcode, qrCode: self.qrCode)
    }
}
