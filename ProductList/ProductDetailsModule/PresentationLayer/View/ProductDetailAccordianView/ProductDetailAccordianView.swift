//
//  ProductDetailAccordianView.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 23/05/26.
//

import Foundation
import SwiftUI

struct ProductDetailAccordianView: View {
    @StateObject var viewModel : ProductDetailAccordianViewModel
    
    var body: some View {
        VStack(spacing: 0) {
            toggleButton
            if viewModel.isExpanded { expandedView }
        }
        .background(Color(.systemBackground))
        .clipShape(
            RoundedRectangle(cornerRadius: 12)
        )
    }
    
    @ViewBuilder
    var toggleButton: some View {
        Button {
            withAnimation(.easeInOut) {
                viewModel.performToggleAction()
            }
        } label: {
            HStack {
                Text(viewModel.title)
                    .foregroundColor(.black)
                    .font(.title2)
                    .multilineTextAlignment(.leading)
                
                Spacer()
                
                Image(systemName:
                        viewModel.isExpanded
                    ? "chevron.up"
                    : "chevron.down"
                )
                .foregroundColor(.black)
            }
            .padding()
        }
    }
    
    @ViewBuilder
    var expandedView: some View {
        VStack(alignment: .leading) {
            Text(viewModel.content)
                .multilineTextAlignment(.leading)
                .padding()
        }
        .frame(maxWidth: .infinity,
               alignment: .leading)
        .transition(
            .opacity.combined(
                with: .move(edge: .top)
            )
        )
    }
}
