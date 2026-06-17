//
//  ShowHideView.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import SwiftUI

struct ShowHideView: ViewModifier {
    let showView: Bool
    
    func body(content: Content) -> some View {
        if showView {
            content
        } else {
            EmptyView()
        }
    }
}

extension View {
    func showHideView(_ showView: Bool = true) -> some View {
        modifier(ShowHideView(showView: showView))
    }
}
