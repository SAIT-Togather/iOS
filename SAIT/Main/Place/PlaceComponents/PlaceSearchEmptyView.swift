//
//  PlaceSearchEmptyView.swift
//  SAIT
//
//  Created by 이머영 on 12/4/26.
//

import SwiftUI

struct PlaceSearchEmptyView: View {
    
    // MARK: - Properties
    
    let hasSearched: Bool
    
    // MARK: - Body
    
    var body: some View {
        
        VStack(spacing: 16) {
            
            emptyIcon
            
            emptyDescription
            
        }
        .padding(.horizontal, 20)
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity
        )
    }
    
}

// MARK: - Components

private extension PlaceSearchEmptyView {
    
    // MARK: - Empty Icon
    
    var emptyIcon: some View {
    
        Image(
            systemName: hasSearched
                ? "magnifyingglass"
                : "mappin.and.ellipse"
        )
        .font(.system(size: 32, weight: .medium))
        .foregroundStyle(SAITColors.primary)
        .frame(width: 80, height: 80)
        .background(SAITColors.lightBlue)
        .clipShape(Circle())
        .accessibilityHidden(true)
        
    }
    
    // MARK: - Empty Description
    
    var emptyDescription: some View {
        
        VStack(spacing: 8) {
            
            Text(
                hasSearched
                    ? "검색 결과가 없어요"
                    : "어떤 장소를 찾고 있나요?"
            )
            .font(.system(size: 16, weight: .semibold))
            .foregroundStyle(SAITColors.primaryText)
            
            Text(
                hasSearched
                    ? "다른 검색어로 다시 검색해 보세요"
                    : "장소 이름이나 주소를 입력해 보세요"
            )
            .font(.system(size: 13))
            .foregroundStyle(SAITColors.secondaryText)
        }
        .multilineTextAlignment(.center)
    }
    
}

// MARK: - Preview

#Preview("검색 전") {

    ZStack {

        SAITColors.background
            .ignoresSafeArea()

        PlaceSearchEmptyView(
            hasSearched: false
        )
    }
}

#Preview("검색 결과 없음") {

    ZStack {

        SAITColors.background
            .ignoresSafeArea()

        PlaceSearchEmptyView(
            hasSearched: true
        )
    }
}
