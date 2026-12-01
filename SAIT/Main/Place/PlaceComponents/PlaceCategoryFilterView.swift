//
//  PlaceCategoryFilterView.swift
//  SAIT
//
//  Created by 이머영 on 11/30/26.
//

import SwiftUI

struct PlaceCategoryFilterView: View {
    
    // MARK: - Properties
    
    @Binding var selectedCategory: PlaceCategory?
    
    // MARK: - Body
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            // MARK: - Title
            
            Text("장소 종류")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(SAITColors.primaryText)
            
            // MARK: - Category Filter
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    
                    categoryButton(
                        title: "전체",
                        icon: "square.grid.2x2",
                        category: nil
                    )
                    
                    ForEach(PlaceCategory.allCases) { category in
                        categoryButton(
                            title: category.title,
                            icon: iconName(for: category),
                            category: category
                        )
                    }
                    
                }
            }
        }
    }
    
}

// MARK: - Components

private extension PlaceCategoryFilterView {
    
    func categoryButton(
        title: String,
        icon: String,
        category: PlaceCategory?
    ) -> some View {
        
        let isSelected = selectedCategory == category
        
        return Button {
            selectedCategory = category
        } label: {
            HStack(spacing: 4) {
                
                Image(systemName: icon)
                    .font(.system(size: 11, weight: .medium))
                    .accessibilityHidden(true)
                
                Text(title)
                    .font(.system(size: 12, weight: .medium))
            }
            .foregroundStyle(
                isSelected
                ? SAITColors.primary
                : SAITColors.secondaryText
            )
            .padding(.horizontal, 10)
            .frame(minHeight: 38)
            .background {
                RoundedRectangle(
                    cornerRadius: 12,
                    style: .continuous
                )
                .fill(
                    isSelected
                    ? SAITColors.lightBlue
                    : SAITColors.cardBackground
                )
            }
            .contentShape(
                RoundedRectangle(cornerRadius: 12)
            )
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
    
    // MARK: - Category Icon
    
    func iconName(for category: PlaceCategory) -> String {
        switch category {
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

// MARK: - Preview

private struct PlaceCategoryFilterPreview: View {

    @State private var selectedCategory: PlaceCategory? = nil

    var body: some View {
        PlaceCategoryFilterView(
            selectedCategory: $selectedCategory
        )
        .padding(20)
        .background(SAITColors.background)
    }
}

#Preview {
    PlaceCategoryFilterPreview()
}
