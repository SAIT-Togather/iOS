//
//  PlaceSearchResultRow.swift
//  SAIT
//
//  Created by 이머영 on 12/4/26.
//

import SwiftUI

struct PlaceSearchResultRow: View {
    
    // MARK: - Properties
    
    let result: PlaceSearchResult
    
    // MARK: - Body
    
    var body: some View {
        
        HStack(spacing: 12) {
            
            categoryIcon
            
            placeInfo
            
            Spacer(minLength: 0)
            
            disclosureIcon
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(SAITColors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
    
}

// MARK: - Components

private extension PlaceSearchResultRow {
    
    // MARK: - Category Icon
    
    var categoryIcon: some View {
        
        Image(systemName: result.category.iconName)
            .font(.system(size: 22, weight: .medium))
            .foregroundStyle(SAITColors.primary)
            .frame(width: 52, height: 52)
            .background(SAITColors.lightBlue)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .accessibilityHidden(true)
    }
    
    // MARK: - Place Info
    
    var placeInfo: some View {
        
        VStack(alignment: .leading, spacing: 5) {
            
            Text(result.name)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(SAITColors.primaryText)
                .lineLimit(1)
            
            Text(result.address)
                .font(.system(size: 12))
                .foregroundStyle(SAITColors.secondaryText)
                .lineLimit(1)
            
            Text(result.category.title)
                .font(.system(size: 11))
                .foregroundStyle(SAITColors.primary)
            
        }
    }
    
    // MARK: - Disclosure Icon
    
    var disclosureIcon: some View {
        
        Image(systemName: "chevron.right")
            .font(.system(size: 12, weight: .semibold))
            .foregroundStyle(SAITColors.secondaryText)
            .accessibilityHidden(true)
    }
    
}

// MARK: - Preview

#Preview {

    ZStack {

        SAITColors.background
            .ignoresSafeArea()

        ScrollView {

            VStack(spacing: 12) {

                ForEach(PlaceSearchMockData.places) { result in

                    PlaceSearchResultRow(result: result)
                }
            }
            .padding(20)
        }
    }
}
