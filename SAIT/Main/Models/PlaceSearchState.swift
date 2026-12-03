//
//  PlaceSearchState.swift
//  SAIT
//
//  Created by 이머영 on 12/4/26.
//

import Foundation

enum PlaceSearchState {
    
    case idle
    
    case loading
    
    case empty
    
    case result([PlaceSearchResult])
    
}
