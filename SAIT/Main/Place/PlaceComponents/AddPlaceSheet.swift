//
//  AddPlaceSheet.swift
//  SAIT
//
//  Created by 이머영 on 12/3/26.
//

import SwiftUI

struct AddPlaceSheet: View {

    // MARK: - Environment

    @Environment(\.dismiss) private var dismiss
    
    // MARK: - State
    
    @State private var searchText = ""
    
    @State private var searchResults: [PlaceSearchResult] = []

    // MARK: - Body

    var body: some View {
        NavigationStack {
            ZStack {

                // MARK: - Background

                SAITColors.background
                    .ignoresSafeArea()

                // MARK: - Content

                VStack(alignment: .leading, spacing: 24) {
                    
                    // MARK: - Search Bar
                    
                    PlaceSearchBar(
                        searchText: $searchText,
                        onSearch: {
                            searchPlaces()
                        }
                    )

                    // MARK: - Search Results
                    
                    if !searchResults.isEmpty {
                        
                        PlaceSearchResultListView(
                            results: searchResults
                        )
                        
                    } else {
                        
                        Spacer(minLength: 0)
                        
                    }

                    Spacer(minLength: 0)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(20)
            }
            .navigationTitle("장소 추가")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("취소") {
                        dismiss()
                    }
                    .foregroundStyle(SAITColors.secondaryText)
                }
            }
        }
    }
}

// MARK: - Actions

private extension AddPlaceSheet {
    
    func searchPlaces() {
        searchResults = PlaceSearchMockData.search(
            query: searchText
        )
    }
    
}

// MARK: - Preview

#Preview {
    Color.clear
        .sheet(isPresented: .constant(true)) {
            AddPlaceSheet()
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
        }
}
