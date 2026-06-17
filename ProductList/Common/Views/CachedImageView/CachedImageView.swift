//
//  CachedImageView.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import SwiftUI

struct CachedImageView<PlaceHolder: View>: View {
    @StateObject var viewModel: CachedImageViewModel
    private let placeHolder: PlaceHolder
    
    init(_ url: URL?, @ViewBuilder placeholder: () -> PlaceHolder) {
        _viewModel = StateObject(wrappedValue: CachedImageViewModel(url))
        self.placeHolder = placeholder()
    }
    var body: some View {
        Group {
            if let image = viewModel.image {
                Image(uiImage: image)
                    .resizable()
            } else {
                placeHolder
            }
        }
        .task {
            await viewModel.fetchImage()
        }
    }
}

