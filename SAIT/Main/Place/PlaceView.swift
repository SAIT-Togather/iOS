//
//  PlaceView.swift
//  SAIT
//
//  Created by 이머영 on 11/12/26.
//

import SwiftUI

struct PlaceView: View {
    
    // MARK: - State
    
    @State private var showsLikedOnly = false
    @State private var selectedStatus: PlaceStatus? = nil
    @State private var selectedCategory: PlaceCategory? = nil
    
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
                            // TODO: 장소 추가 화면 연결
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
                    
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 32)
            }
        }
    }
    
}

// MARK: - Preview

#Preview {
    PlaceView()
}
