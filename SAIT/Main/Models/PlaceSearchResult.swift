//
//  PlaceSearchResult.swift
//  SAIT
//
//  Created by 이머영 on 12/4/26.
//

import Foundation

struct PlaceSearchResult: Identifiable {
    
    // MARK: - Properties
    
    let id: UUID
    
    let name: String
    
    let address: String
    
    let category: PlaceCategory
    
    // MARK: - Initialization
    
    init(
        id: UUID = UUID(),
        name: String,
        address: String,
        category: PlaceCategory
    ) {
        self.id = id
        self.name = name
        self.address = address
        self.category = category
    }
    
}
