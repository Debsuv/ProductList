//
//  ProductDetailAccordianViewModel.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 23/05/26.
//

import Foundation

@MainActor
final class ProductDetailAccordianViewModel: ObservableObject {
    private(set) var title: String
    private(set) var  content: String
    
    @Published private(set) var isExpanded: Bool
    init(title: String, content: String, isExpanded: Bool = false) {
        self.title = title
        self.content = content
        self.isExpanded = isExpanded
    }
    
    func performToggleAction() {
        isExpanded.toggle()
    }
}
