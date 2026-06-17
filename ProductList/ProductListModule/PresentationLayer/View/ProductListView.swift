//
//  ProductListView.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import SwiftUI

struct ProductListView: View {
    @StateObject var viewModel = ProductListViewModel()
    @Namespace private var animationNamespace

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack {
                    products
                    bottomLoader
                }
            }
            .showLoader(shouldDisplayLoader: viewModel.shouldShowFullScreenLoader)
            .listStyle(.plain)
            .navigationTitle("Products")
            .navigationBarTitleDisplayMode(.automatic)
            .navigationDestination(for: ListProduct.self, destination: { product in
                ProductDetailView(viewModel: ProductDetailViewModel(product.id), namespace: animationNamespace)
            })
        }
        .task {
            await viewModel.loadProducts()
        }
    }
    
    @ViewBuilder
    var products: some View {
        ForEach(viewModel.products, id: \.id) { product in
            NavigationLink(value: product) {
                ProductRowView(product: product, namespace: animationNamespace)
            }
            .task {
                await viewModel.loadMore(currentProduct: product)
            }
        }
    }
    
    @ViewBuilder
    var bottomLoader: some View {
        HStack {
            Spacer()
            ProgressView()
                .progressViewStyle(.circular)
                .controlSize(.large)
            Spacer()
        }
        .id("Loading View")
        .showHideView(viewModel.shouldDisplayBottomLoader)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ProductListView()
    }
}


