//
//  PlaceView.swift
//  SAIT
//
//  Created by 이머영 on 11/12/26.
//

import SwiftUI

struct PlaceView: View {
    
    // MARK: - Environment
    
    @EnvironmentObject private var placeStore: PlaceStore
    
    // MARK: - State
    
    @State private var showsLikedOnly = false
    @State private var selectedStatus: PlaceStatus? = nil
    @State private var selectedCategory: PlaceCategory? = nil
    @State private var isShowingAddPlaceSheet = false
    
    // MARK: - Body
    
    var body: some View {
        ZStack {
            
            // MARK: - Background
            
            SAITColors.background
                .ignoresSafeArea()
            
            // MARK: - Content
            
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    
                    // MARK: - Header
                    
                    PlaceHeaderView(
                        showsLikedOnly: $showsLikedOnly,
                        onAddPlace: {
                            isShowingAddPlaceSheet = true
                        }
                    )
                    
                    // MARK: - Status Filter
                    
                    PlaceStatusFilterView(
                        selectedStatus: $selectedStatus
                    )
                    
                    // MARK: - Category Filter
                    
                    PlaceCategoryFilterView(
                        selectedCategory: $selectedCategory
                    )
                    
                    // MARK: - Place List
                    
                    PlaceListView(
                        places: filteredPlaces,
                        hasSavedPlaces: !placeStore.places.isEmpty,
                        onToggleLike: { id in
                            placeStore.toggleLike(id: id)
                        }
                    )
                    
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 32)
            }
        }
        .sheet(isPresented: $isShowingAddPlaceSheet) {
            AddPlaceSheet()
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
        }
    }
    
}

// MARK: - Computed Properties

private extension PlaceView {
    
    var filteredPlaces: [CouplePlace] {
        placeStore.places.filter { place in
            
            let matchesLike = !showsLikedOnly || place.isLiked
            
            let matchesStatus = selectedStatus == nil || place.status == selectedStatus
            
            let matchesCategory = selectedCategory == nil || place.category == selectedCategory
            
            return matchesLike && matchesStatus && matchesCategory
        }
    }
    
}

// MARK: - Preview

#Preview {
    PlaceView()
        .environmentObject(
            PlaceStore(places: PlaceMockData.places)
        )
}
