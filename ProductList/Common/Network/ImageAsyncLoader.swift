//
//  ImageAsyncLoader.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import Foundation
import UIKit

protocol ImageCacheProtocol {
    subscript(_ url: URL) -> UIImage? { get set }
}

final class ImageCache: ImageCacheProtocol, @unchecked Sendable {
    
    private let imageCache: NSCache<NSURL, UIImage> = NSCache<NSURL, UIImage>()
    
    subscript(url: URL) -> UIImage? {
        get {
            imageCache.object(forKey: url as NSURL)
        }
        
        set {
            guard let image = newValue else {
                imageCache.removeObject(forKey: url as NSURL)
                return
            }
            
            imageCache.setObject(image, forKey: url as NSURL)
        }
    }
    
}


protocol ImageLoaderProtocol: Sendable {
    func fetchImage(from url: URL) async throws -> UIImage
}

actor ImageLoaderService: ImageLoaderProtocol {
    
    private let session: URLSession
    private var cache: ImageCacheProtocol
    private var runningTasks: [URL: Task<UIImage, Error>] = [:]
    
    static let sharedInstance: ImageLoaderProtocol = ImageLoaderService()
    
    init(
        session: URLSession = .shared,
        cache: ImageCacheProtocol = ImageCache()
    ) {
        self.session = session
        self.cache = cache
    }
    
    func fetchImage(from url: URL) async throws -> UIImage {
        
        // Return cached image
        if let cachedImage = cache[url] {
            return cachedImage
        }
        
        // Existing running task
        if let task = runningTasks[url] {
            return try await task.value
        }
        
        let task = Task<UIImage, Error> {
            defer {
                removeTask(for: url)
            }
            // Download image
            let (data, _) = try await session.data(from: url)
            
            guard let image = UIImage(data: data) else {
                throw URLError(.badServerResponse)
            }
            
            // Cache image
            storeImage(image, for: url)
            
            return image
        }
        
        return try await task.value
    }

    private func storeImage(
        _ image: UIImage,
        for url: URL
    ) {
        cache[url] = image
    }
    
    private func removeTask(for url: URL) {
        runningTasks[url] = nil
    }
    
    private func addTask(for url: URL, task: Task<UIImage, Error>) {
        runningTasks[url] = task
    }
}
