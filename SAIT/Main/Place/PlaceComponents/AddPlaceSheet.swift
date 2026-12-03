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
    
    @State private var searchState: PlaceSearchState = .idle
    
    @State private var searchTask: Task<Void, Never>?
    
    // MARK: - Computed Properties
    
    private var isLoading: Bool {
        
        if case .loading = searchState {
            
            return true
            
        }
        
        return false
    }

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
                        isLoading: isLoading,
                        onSearch: {
                            searchPlaces()
                        }
                    )

                    // MARK: - Search Content
                    
                    searchContent
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(20)
            }
            .navigationTitle("장소 추가")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                
                ToolbarItem(placement: .cancellationAction) {
                    
                    Button("취소") {
                        searchTask?.cancel()
                        
                        dismiss()
                    }
                    .foregroundStyle(SAITColors.secondaryText)
                }
            }
        }
        .onChange(of: searchText) { _, newValue in
            
            if newValue.trimmingCharacters(
                in: .whitespacesAndNewlines
            ).isEmpty {
                resetSearch()
            }
        }
        .onDisappear {
            searchTask?.cancel()
        }
    }
    
}

// MARK: - Components

private extension AddPlaceSheet {
    
    // MARK: - Search Content
    
    @ViewBuilder
    var searchContent: some View {
        
        switch searchState {
            
        case .idle:
            PlaceSearchEmptyView(
                hasSearched: false
            )
            
        case .loading:
            PlaceSearchLoadingView()
            
        case .empty:
            PlaceSearchEmptyView(
                hasSearched: true
            )
            
        case .result(let results):
            PlaceSearchResultListView(
                results: results
            )
            
        }
    }
    
}

// MARK: - Actions

private extension AddPlaceSheet {
    
    func searchPlaces() {
        let query = searchText.trimmingCharacters(
            in: .whitespacesAndNewlines
        )
        
        guard !query.isEmpty, !isLoading else {
            
            return
        }
        
        searchTask?.cancel()
        
        searchState = .loading
        
        searchTask = Task { @MainActor in
            
            do {
                
                // TODO: 실제 API 연동 시 제거
                try await Task.sleep(
                    for: .milliseconds(800)
                )
                
                try Task.checkCancellation()
                
                let results = PlaceSearchMockData.search(
                    query: query
                )
                
                searchState = results.isEmpty
                    ? .empty
                    : .result(results)
                
                searchTask = nil
                
            } catch {
                
                // 검색 취소 시 결과를 갱신하지 않음
                return
            }
        }
    }
    
    // MARK: Reset Search
    
    func resetSearch() {
        
        searchTask?.cancel()
        
        searchTask = nil
        
        searchState = .idle
        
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
