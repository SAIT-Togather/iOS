//
//  PlaceListView.swift
//  SAIT
//
//  Created by 이머영 on 12/2/26.
//

import SwiftUI

struct PlaceListView: View {
    
    // MARK: - Properties
    
    let places: [CouplePlace]
    
    let hasSavedPlaces: Bool
    
    let onToggleLike: (UUID) -> Void
    
    // MARK: - Body
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            // MARK: - Place Count
            
            placeCountLabel
            
            // MARK: - Place List
            
            if places.isEmpty {
                
                PlaceEmptyView(
                    hasSavedPlaces: hasSavedPlaces
                )
                
            } else {
                
                LazyVStack(spacing: 12) {
                    ForEach(places) { place in
                        PlaceRowView(
                            place: place,
                            onToggleLike: {
                                onToggleLike(place.id)
                            }
                        )
                    }
                }
                
            }
            
        }
    }
    
}

// MARK: - Components

private extension PlaceListView {
    
    // MARK: - Place Count
    
    var placeCountLabel: some View {
        HStack(spacing: 4) {
            Text("저장한 장소")
                .foregroundStyle(SAITColors.primaryText)
            
            Text("\(places.count)개")
                .foregroundStyle(SAITColors.primary)
        }
        .font(.system(size: 14, weight: .semibold))
    }
    
}

// MARK: - Preview

#Preview {
    ZStack {
        SAITColors.background
            .ignoresSafeArea()
        
        ScrollView {
            PlaceListView(
                places: PlaceMockData.places,
                hasSavedPlaces: true,
                onToggleLike: { id in
                    print("좋아요 버튼 선택: \(id)")
                }
            )
            .padding(20)
        }
    }
}
