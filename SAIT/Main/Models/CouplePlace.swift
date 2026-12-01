//
//  CouplePlace.swift
//  SAIT
//
//  Created by 이머영 on 12/1/26.
//

import Foundation

struct CouplePlace: Identifiable {
    
    let id: UUID
    
    var name: String
    var address: String
    
    var status: PlaceStatus
    var category: PlaceCategory
    
    var isLiked: Bool
    
    // MARK: - Initializer
    
    init(
        id: UUID = UUID(),
        name: String,
        address: String,
        status: PlaceStatus,
        category: PlaceCategory,
        isLiked: Bool = false
    ) {
        self.id = id
        self.name = name
        self.address = address
        self.status = status
        self.category = category
        self.isLiked = isLiked
    }
    
}
