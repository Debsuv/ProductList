//
//  ProductRowView.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import Foundation
import SwiftUI

struct ProductRowView: View {
    
    let product: ListProduct
    let namespace: Namespace.ID
    
    var body: some View {
        VStack {
            HStack {
                CachedImageView(self.product.listThumbnail,
                                placeholder: {
                    ProgressView()
                        .progressViewStyle(.circular)
                        .tint(.white)
                        .colorInvert()
                })
                .aspectRatio(contentMode: .fill)
                .frame(width: 100, height: 100)
                .clipShape(RoundedRectangle(cornerRadius: 0))
                .zIndex(0)
                .matchedGeometryEffect(
                    id: "image_\(product.id)",
                    in: namespace,
                    isSource: true
                )
                
                LazyVStack(alignment: .leading) {
                    Text(product.title)
                        .font(.headline)
                        .foregroundStyle(.black)
                        .fixedSize(horizontal: false, vertical: true)
                        .multilineTextAlignment(.leading)
                        .padding(.vertical, 10)
                    
                    Text(product.displayPrice)
                        .font(.title2)
                        .foregroundStyle(.black)
                        .padding(.bottom, 10)

                    Text(product.description)
                        .font(.subheadline)
                        .foregroundStyle(.black)
                        .fixedSize(horizontal: false, vertical: true)
                        .multilineTextAlignment(.leading)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
                .padding(.horizontal, 5)
                
                Image(systemName: "chevron.right")
                    .font(.subheadline)
                    .foregroundStyle(.black)
            }
            .padding(.vertical, 5)
            .alignmentGuide(.leading) { _ in return 5 }
            
            Divider()
                .foregroundColor(.black)
                .controlSize(.regular)
        }
        .padding(.horizontal, 5)
        //.id(product.id)
    }
}
