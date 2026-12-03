//
//  PlaceSearchResultListView.swift
//  SAIT
//
//  Created by 이머영 on 12/4/26.
//

import SwiftUI

struct PlaceSearchResultListView: View {
    
    // MARK: - Properties
    
    let results: [PlaceSearchResult]
    
    // MARK: - Body
    
    var body: some View {
        
        ScrollView {
            
            VStack(alignment: .leading, spacing: 12) {
                
                resultCountLabel
                
                LazyVStack(spacing: 12) {
                    
                    ForEach(results) { result in
                    
                        PlaceSearchResultRow(
                            result: result
                        )
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.bottom, 20)
        }
        .scrollIndicators(.hidden)
        .scrollDismissesKeyboard(.interactively)
    }
    
}

// MARK: - Components

private extension PlaceSearchResultListView {
    
    // MARK: - Result Count Label
    
    var resultCountLabel: some View {
        
        HStack(spacing: 4) {
            
            Text("검색 결과")
                .foregroundStyle(SAITColors.primaryText)
            
            Text("\(results.count)개")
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

        PlaceSearchResultListView(
            results: PlaceSearchMockData.places
        )
        .padding(20)
    }
    
}
