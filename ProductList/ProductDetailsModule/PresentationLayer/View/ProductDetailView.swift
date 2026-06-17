//
//  ProductDetailView.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import SwiftUI

struct ProductDetailView: View {
    @StateObject var viewModel: ProductDetailViewModel
    let namespace: Namespace.ID

    var body: some View {
        contentView
            .navigationTitle("Product Detail")
            .navigationBarTitleDisplayMode(.inline)
            .task {
                await viewModel.fetchProductDetails()
            }
    }
    
    @ViewBuilder
    var contentView: some View {
        if let product = viewModel.productDetail {
            productView(product)
        } else {
            loadingView
        }
    }

    @ViewBuilder
    var loadingView: some View {
        EmptyView()
            .showLoader(shouldDisplayLoader: true)
    }
    
    @ViewBuilder
    func productView(_ product: ProductDetail) -> some View {
        ScrollView {
            VStack {
                ProductImageCarouselView(images: viewModel.productImages, productID: product.id, namespace: namespace)
                    .frame(height: 200)
                    .padding(.bottom, 8)
                    .padding(.top, 10)
                
                Text(product.title)
                    .foregroundStyle(.black)
                    .font(.largeTitle)
                    .padding(.bottom, 8)
                
                Text(product.description)
                    .foregroundStyle(.black)
                    .font(.title2)
                    .padding(.bottom, 8)
                
                ProductDetailAccordianView(viewModel: ProductDetailAccordianViewModel(title: "Shipping",
                                                                                      content: product.shippingInformation))
                
                ProductDetailAccordianView(viewModel: ProductDetailAccordianViewModel(title: "Warranty",
                                                                                      content: product.warrantyInformation))
            }
            .frame(maxWidth: .infinity, alignment: .top)
            .padding(.horizontal, 5)
        }
    }
}

struct ProductImageCarouselView: View {
    let images: [String]
    let productID: Int
    var namespace: Namespace.ID
        
    var body: some View {
        TabView {
            ForEach(images, id: \.self) { imageURLStr in
                CachedImageView(URL(string: imageURLStr),
                                placeholder: {
                    ProgressView()
                        .progressViewStyle(.circular)
                        .tint(.white)
                        .colorInvert()
                })
                .zIndex(1)
                .clipShape(RoundedRectangle(cornerRadius: 0))
                .aspectRatio(contentMode: .fill)
                .matchedGeometryEffect(
                    id: "image_\(productID)",
                    in: namespace,
                    isSource: false
                )
            }
        }
        .tabViewStyle(.page(indexDisplayMode: .automatic))
    }
}
