//
//  PlaceSearchMockData.swift
//  SAIT
//
//  Created by 이머영 on 12/4/26.
//

import Foundation

struct PlaceSearchMockData {

    // MARK: - Mock Data

    static let places: [PlaceSearchResult] = [

        PlaceSearchResult(
            name: "할리스 성수점",
            address: "서울 성동구 성수동",
            category: .cafe
        ),

        PlaceSearchResult(
            name: "할리스 강남점",
            address: "서울 강남구 역삼동",
            category: .cafe
        ),

        PlaceSearchResult(
            name: "스타벅스 성수점",
            address: "서울 성동구 성수동",
            category: .cafe
        ),

        PlaceSearchResult(
            name: "연남동 파스타",
            address: "서울 마포구 연남동",
            category: .restaurant
        ),

        PlaceSearchResult(
            name: "서울숲",
            address: "서울 성동구 성수동",
            category: .park
        ),

        PlaceSearchResult(
            name: "여의도 한강공원",
            address: "서울 영등포구 여의동",
            category: .park
        ),

        PlaceSearchResult(
            name: "남산서울타워",
            address: "서울 용산구 남산공원길",
            category: .tourism
        ),

        PlaceSearchResult(
            name: "코엑스 아쿠아리움",
            address: "서울 강남구 삼성동",
            category: .tourism
        ),

        PlaceSearchResult(
            name: "코엑스몰",
            address: "서울 강남구 삼성동",
            category: .other
        )
    ]
    
}

// MARK: Search

extension PlaceSearchMockData {
    
    static func search(
        query: String
    ) -> [PlaceSearchResult] {
        
        let trimmedQuery = query.trimmingCharacters(
            in: .whitespacesAndNewlines
        )
        
        guard !trimmedQuery.isEmpty else {
            return []
        }
        
        return places.filter { place in
            
            let matchesName = place.name
                .localizedCaseInsensitiveContains(trimmedQuery)
            
            let matchesAddress = place.address
                .localizedCaseInsensitiveContains(trimmedQuery)
            
            let matchesCategory = place.category.title
                .localizedCaseInsensitiveContains(trimmedQuery)
            
            return matchesName || matchesAddress || matchesCategory
        }
    }
    
}
