//
//  PlaceEmptyView.swift
//  SAIT
//
//  Created by 이머영 on 12/3/26.
//

import SwiftUI

struct PlaceEmptyView: View {

    // MARK: - Properties
    
    let hasSavedPlaces: Bool
    
    // MARK: - Body

    var body: some View {
        VStack(spacing: 16) {
            
            emptyIcon
            
            emptyDescription
            
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 20)
        .padding(.vertical, 40)
        .background {
            RoundedRectangle(
                cornerRadius: 16,
                style: .continuous
            )
            .fill(SAITColors.cardBackground)
        }
        
    }
    
}

// MARK: - Components

private extension PlaceEmptyView {
    
    // MARK: - Empty Icon
    
    var emptyIcon: some View {
        Image(
            systemName: hasSavedPlaces
                ? "magnifyingglass"
                : "mappin.and.ellipse"
        )
        .font(.system(size: 28, weight: .medium))
        .foregroundStyle(SAITColors.primary)
        .frame(width: 64, height: 64)
        .background(SAITColors.lightBlue)
        .clipShape(Circle())
        .accessibilityHidden(true)
    }
    
    // MARK: - Empty Description
    
    var emptyDescription: some View {
        VStack(spacing: 8) {
            
            Text(
                hasSavedPlaces
                    ? "조건에 맞는 장소가 없어요"
                    : "아직 저장한 장소가 없어요"
            )
            .font(.system(size: 16, weight: .semibold))
            .foregroundStyle(SAITColors.primaryText)
            
            Text(
                hasSavedPlaces
                    ? "다른 필터를 선택해 보세요"
                    : "우리 둘만의 특별한 장소를 추가해 보세요"
            )
            .font(.system(size: 13))
            .foregroundStyle(SAITColors.secondaryText)

        }
        .multilineTextAlignment(.center)
    }
    
}

// MARK: - Preview

#Preview {
    ZStack {
        SAITColors.background
            .ignoresSafeArea()

        VStack(spacing: 20) {

            PlaceEmptyView(hasSavedPlaces: false)

            PlaceEmptyView(hasSavedPlaces: true)

            Spacer()
        }
        .padding(20)
    }
}
