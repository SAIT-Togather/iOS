//
//  PlaceMockData.swift
//  SAIT
//
//  Created by 이머영 on 12/1/26.
//

import Foundation

struct PlaceMockData {
    
    static let places: [CouplePlace] = [
        CouplePlace(
            name: "성수동 카페",
            address: "서울 성동구 성수동",
            status: .wantToGo,
            category: .cafe,
            isLiked: true
        ),
        CouplePlace(
            name: "여의도 카페",
            address: "서울 여의도",
            status: .wantToGo,
            category: .cafe,
            isLiked: true
        ),
        CouplePlace(
            name: "강남 카페",
            address: "서울 강님",
            status: .wantToGo,
            category: .cafe,
            isLiked: true
        ),
        CouplePlace(
            name: "한강공원",
            address: "서울 영등포구 여의동",
            status: .visited,
            category: .park,
            isLiked: true
        ),
        CouplePlace(
            name: "연남동 파스타",
            address: "서울 마포구 연남동",
            status: .wantToGo,
            category: .restaurant,
            isLiked: false
        ),
        CouplePlace(
            name: "남산서울타워",
            address: "서울 용산구 남산공원길",
            status: .visited,
            category: .tourism,
            isLiked: false
        )
    ]
    
}
