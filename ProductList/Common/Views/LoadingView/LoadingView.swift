//
//  LoadingView.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import SwiftUI

struct LoadingView: ViewModifier {
    let shouldDisplayLoader: Bool

    func body(content: Content) -> some View {
        ZStack {
            content

            if shouldDisplayLoader {
                Color.black.opacity(0.3) // semi-transparent background
                    .edgesIgnoringSafeArea(.all)
                  ProgressView()
                    .progressViewStyle(.circular)
                    .controlSize(.large)
                    .tint(.white)
            }
        }
    }
}
//
extension View {
    func showLoader(shouldDisplayLoader: Bool) -> some View {
        modifier(LoadingView(shouldDisplayLoader: shouldDisplayLoader))
    }
}
