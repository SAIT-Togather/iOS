//
//  PlaceRowView.swift
//  SAIT
//
//  Created by 이머영 on 12/2/26.
//

import SwiftUI

struct PlaceRowView: View {
    
    // MARK: - Properties
    
    let place: CouplePlace
    
    let onToggleLike: () -> Void
    
    // MARK: - Body
    
    var body: some View {
        HStack(spacing: 12) {
            
            categoryIcon
            
            placeInfo
            
            Spacer(minLength: 0)
            
            likeButton
            
        }
        .padding(14)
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

private extension PlaceRowView {
    
    // MARK: - Category Icon
    
    var categoryIcon: some View {
        Image(systemName: place.category.iconName)
            .font(.system(size: 28, weight: .medium))
            .foregroundStyle(SAITColors.primary)
            .frame(width: 76, height: 76)
            .background(SAITColors.lightBlue)
            .clipShape(
                RoundedRectangle(
                    cornerRadius: 12,
                    style: .continuous
                )
            )
            .accessibilityHidden(true)
    }
    
    // MARK: - Place Info
    
    var placeInfo: some View {
        VStack(alignment: .leading, spacing: 6) {
            
            Text(place.name)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(SAITColors.primaryText)
                .lineLimit(1)
            
            Text(place.address)
                .font(.system(size: 12))
                .foregroundStyle(SAITColors.secondaryText)
                .lineLimit(1)
            
            HStack(spacing: 8) {
                
                statusBadge
                
                Text(place.category.title)
                    .font(.system(size: 11))
                    .foregroundStyle(SAITColors.secondaryText)
                    .lineLimit(1)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    // MARK: - Status Badge
    
    var statusBadge: some View {
        Text(place.status.title)
            .font(.system(size: 11, weight: .semibold))
            .foregroundStyle(statusColor)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(statusColor.opacity(0.1))
            .clipShape(
                RoundedRectangle(cornerRadius: 6)
            )
    }
    
    // MARK: - Status Color
    
    var statusColor: Color {
        switch place.status {
        case .wantToGo:
            return SAITColors.primary
        case .visited:
            return .green
        }
    }
    
    // MARK: - Like Button
    
    var likeButton: some View {
        Button(action: onToggleLike) {
            Image(
                systemName: place.isLiked
                    ? "heart.fill"
                    : "heart"
            )
            .font(.system(size: 20, weight: .medium))
            .foregroundStyle(
                place.isLiked
                    ? SAITColors.primary
                    : SAITColors.secondaryText
            )
            .frame(width: 44, height: 44)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(
            place.isLiked ? "좋아요 취소" : "좋아요"
        )
    }
    
}

// MARK: - Preview

#Preview {
    VStack(spacing: 12) {
        ForEach(PlaceMockData.places) { place in
            PlaceRowView(
                place: place,
                onToggleLike: {
                    print("좋아요 버튼 선택: \(place.name)")
                }
            )
        }

        Spacer()
    }
    .padding(20)
    .background(SAITColors.background)
}
