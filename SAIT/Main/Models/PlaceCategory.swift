//
//  PlaceCategory.swift
//  SAIT
//
//  Created by 이머영 on 11/30/26.
//

import Foundation

enum PlaceCategory: String, CaseIterable, Identifiable {
    
    case cafe
    case restaurant
    case park
    case tourism
    case other
    
    // MARK: - Identifiable
    
    var id: Self { self }
    
    // MARK: - Title
    
    var title: String {
        switch self {
        case .cafe:
            return "카페"
        case .restaurant:
            return "음식점"
        case .park:
            return "공원"
        case .tourism:
            return "관광"
        case .other:
            return "기타"
        }
    }
    
    // MARK: - Icon
    
    var iconName: String {
        switch self {
        case .cafe:
            return "cup.and.saucer"
        case .restaurant:
            return "fork.knife"
        case .park:
            return "tree"
        case .tourism:
            return "camera"
        case .other:
            return "mappin.circle"
        }
    }
    
}
