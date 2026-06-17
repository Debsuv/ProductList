//
//  ProductDetailViewModel.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import Foundation

@MainActor
final class ProductDetailViewModel: ObservableObject {
    
    private let productID: Int
    private var productDetailService: ProductDetailServiceProtocol
    @Published var viewState: ProductDetailViewState = .isLoading
    
    init(_ productID: Int, productDetailService: ProductDetailServiceProtocol = ProductDetailService()) {
        self.productID = productID
        self.productDetailService = productDetailService
    }
    
    var productDetail: ProductDetail? {
        switch self.viewState {
        case .idle(let productDetail):
            return productDetail
        default:
            return nil
        }
    }
    
    var productImages: [String] { productDetail?.images ?? [""] }
    
    func fetchProductDetails() async {
        self.viewState = .isLoading
        do {
            let response = try await productDetailService.fetchProductDetail(productID)
            self.viewState = .idle(response)
            debugPrint("received response for \(self.productID)")
        } catch {
            debugPrint("Error \(error.localizedDescription) for \(productID)")
            self.viewState = .error("\(error.localizedDescription)")
        }
    }
}
