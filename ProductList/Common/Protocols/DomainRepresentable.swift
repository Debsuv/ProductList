//
//  DomainRepresentable.swift
//  ProductList
//
//  Created by Debanjan Chakraborty on 17/06/26.
//

import Foundation

protocol DomainRepresentable {
    associatedtype DomainModel
    var toDomain: DomainModel { get }
}
