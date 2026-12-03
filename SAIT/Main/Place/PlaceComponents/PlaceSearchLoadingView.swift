//
//  PlaceSearchLoadingView.swift
//  SAIT
//
//  Created by 이머영 on 12/4/26.
//

import SwiftUI

struct PlaceSearchLoadingView: View {

    // MARK: - Body

    var body: some View {
        
        VStack(spacing: 16) {
            
            loadingIndicator
            
            loadingDescription
            
        }
        .padding(.horizontal, 20)
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity
        )
    }
    
}

// MARK: - Components

private extension PlaceSearchLoadingView {
    
    // MARK: - Loading Indicator
    
    var loadingIndicator: some View {
        
        ProgressView()
            .progressViewStyle(.circular)
            .tint(SAITColors.primary)
            .controlSize(.large)
            .frame(width: 80, height: 80)
    }
    
    // MARK: - Loading Description
    
    var loadingDescription: some View {
        
        VStack(spacing: 8) {
            
            Text("장소를 검색하고 있어요")
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(SAITColors.primaryText)
            
            Text("잠시만 기다려 주세요")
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

        PlaceSearchLoadingView()
    }
}
