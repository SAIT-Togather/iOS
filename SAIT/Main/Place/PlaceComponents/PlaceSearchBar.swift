//
//  PlaceSearchBar.swift
//  SAIT
//
//  Created by 이머영 on 12/3/26.
//

import SwiftUI

struct PlaceSearchBar: View {
    
    // MARK: - Properties
    
    @Binding var searchText: String
    
    var isLoading: Bool = false
    
    let onSearch: () -> Void
    
    // MARK: - Focus
    
    @FocusState private var isSearchFocused: Bool
    
    // MARK: - Validation
    
    private var trimmedSearchText: String {
        searchText.trimmingCharacters(
            in: .whitespacesAndNewlines
        )
    }
    
    private var canSearch: Bool {
        !trimmedSearchText.isEmpty && !isLoading
    }
    
    // MARK: - Body
    
    var body: some View {
        HStack(spacing: 8) {
            searchField
                .disabled(isLoading)
            
            searchButton
        }
    }
}

// MARK: - Components

private extension PlaceSearchBar {
    
    // MARK: Search Field
    
    var searchField: some View {
        HStack(spacing: 8) {
            
            Image(systemName: "magnifyingglass")
                .font(.system(size: 16, weight: .medium))
                .foregroundStyle(SAITColors.secondaryText)
            
            TextField(
                "우리 둘만의 장소를 찾아보세요",
                text: $searchText
            )
            .font(.system(size: 14))
            .foregroundStyle(SAITColors.primaryText)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
            .focused($isSearchFocused)
            .submitLabel(.search)
            .onSubmit {
                performSearch()
            }
            .accessibilityLabel("장소 검색어")
            
            if !searchText.isEmpty {
                clearButton
            }
        }
        .padding(.horizontal, 12)
        .frame(height: 48)
        .frame(maxWidth: .infinity)
        .background(SAITColors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay {
            RoundedRectangle(cornerRadius: 12)
                .stroke(SAITColors.border, lineWidth: 1)
        }
    }
    
    // MARK: - Clear Button
    
    var clearButton: some View {
        Button {
            searchText = ""
        } label: {
            Image(systemName: "xmark.circle.fill")
                .font(.system(size: 16))
                .foregroundStyle(SAITColors.secondaryText)
                .frame(width: 44, height: 44)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("검색어 지우기")
    }
    
    // MARK: - Search Button
    
    var searchButton: some View {
        Button {
            performSearch()
        } label: {
            Text("검색")
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: 64, height: 48)
                .background(
                    SAITColors.primary
                        .opacity(canSearch ? 1 : 0.4)
                )
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
        .disabled(!canSearch)
    }
    
}

// MARK: - Actions

private extension PlaceSearchBar {
    
    func performSearch() {
        guard canSearch else {
            return
        }
        
        isSearchFocused = false
        
        onSearch()
    }
    
}

// MARK: - Preview

#Preview {
    @Previewable @State var searchText = ""

    ZStack {
        SAITColors.background
            .ignoresSafeArea()

        VStack {
            PlaceSearchBar(
                searchText: $searchText,
                onSearch: {
                    print("검색: \(searchText)")
                }
            )

            Spacer()
        }
        .padding(20)
    }
}
