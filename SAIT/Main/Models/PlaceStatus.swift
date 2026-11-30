//
//  PlaceStatus.swift
//  SAIT
//
//  Created by 이머영 on 11/30/26.
//

import Foundation

enum PlaceStatus: String, CaseIterable, Identifiable {
    
    case wantToGo
    case visited
    
    // MARK: - Identifiable
    
    var id: Self { self }
    
    // MARK: - Title
    
    var title: String {
        switch self {
        case .wantToGo:
            return "가고 싶은 곳"
        case .visited:
            return "다녀온 곳"
        }
    }
    
}
