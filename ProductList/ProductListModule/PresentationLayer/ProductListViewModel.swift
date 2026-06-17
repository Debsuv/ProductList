//
//  ProductListViewModel.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import Foundation

@MainActor
final class ProductListViewModel: ObservableObject {
    @Published private(set) var products: [ListProduct] = []
    private(set) var totalProducts: Int = 0
    @Published var viewState: ProductListViewState
    private let productService: ProductListServiceProtocol
    
    init(productService: ProductListServiceProtocol = ProductListService()) {
        self.productService = productService
        self.viewState = .idle(0)
    }
    
    var shouldDisplayBottomLoader: Bool {
        totalProducts > 0 &&
        products.count > 0 &&
        totalProducts != products.count
    }
    
    var shouldShowFullScreenLoader: Bool { products.isEmpty && viewState == .isLoading }
    
    private var shouldLoadProducts: Bool {
        guard viewState != .isLoading else { return false }
        if self.totalProducts == self.products.count {
            if self.products.count == 0 {
                // should continue
                return true
            } else {
                // We have displayed all fetchable products, so no more API call
                return false
            }
        }
        return true
    }
    
    func loadProducts() async {
        guard shouldLoadProducts else { return } // API is being called
        
        debugPrint("fetch API called. Current products is \(self.products.count)")
        self.viewState = .isLoading
        let productPagination = ProductPagination(limit: 5, skip: products.count)
        do {
            let response = try await productService.fetchProductList(productPagination)
            
            self.products.append(contentsOf: response.products)
            if self.totalProducts != response.total {
                self.totalProducts = response.total
            }
            self.viewState = .idle(self.products.count)
            
            debugPrint("received response for \(self.products.count)")
        } catch {
            debugPrint("Error \(error.localizedDescription) for \(productPagination)")
            self.viewState = .error("\(error.localizedDescription)")
        }
    }
    
    func loadMore(currentProduct: ListProduct) async {
        guard let index = products.firstIndex(where: {
                $0.id == currentProduct.id
            }) else { return }
            
        let thresholdIndex = products.index(
            products.endIndex,
            offsetBy: -2
        )
        
        if index >= thresholdIndex {
            debugPrint("\(#function) has been called")
            await loadProducts()
        }
    }
}
