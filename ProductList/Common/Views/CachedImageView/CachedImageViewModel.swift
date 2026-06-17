//
//  CachedImageViewModel.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import Foundation
import UIKit

@MainActor
final class CachedImageViewModel: ObservableObject {
    private var imageURL: URL?
    private let imageNetworkService: ImageLoaderProtocol
    
    @Published var image: UIImage?
    @Published var isLoading: Bool
    
    init(_ url: URL?, imageNetworkService: ImageLoaderProtocol = ImageLoaderService.sharedInstance) {
        self.imageURL = url
        self.imageNetworkService = imageNetworkService
        self.isLoading = false
    }
    
    func fetchImage() async {
        guard let imageURL else { return }
                
        isLoading = true
        
        defer {
            isLoading.toggle()
        }
        
        do {
            image = try await imageNetworkService.fetchImage(from: imageURL)
        } catch {
            debugPrint("Image API error : \(error.localizedDescription)")
        }
    }
}
