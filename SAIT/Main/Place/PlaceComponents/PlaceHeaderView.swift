//
//  PlaceHeaderView.swift
//  SAIT
//
//  Created by 이머영 on 11/29/26.
//

import SwiftUI

struct PlaceHeaderView: View {

    // MARK: - Properties

    @Binding var showsLikedOnly: Bool

    let onAddPlace: () -> Void

    // MARK: - Body

    var body: some View {
        HStack(alignment: .center, spacing: 12) {

            // MARK: - Title

            VStack(alignment: .leading, spacing: 6) {
                Text("우리의 장소")
                    .font(.system(size: 26, weight: .bold))
                    .foregroundStyle(SAITColors.primaryText)

                Text("우리 둘만의 특별한 장소를 모아봐요")
                    .font(.system(size: 12))
                    .foregroundStyle(SAITColors.secondaryText)
            }

            Spacer(minLength: 8)

            // MARK: - Like Filter

            Button {
                showsLikedOnly.toggle()
            } label: {
                Image(
                    systemName: showsLikedOnly
                        ? "heart.fill"
                        : "heart"
                )
                .font(.system(size: 20, weight: .semibold))
                .foregroundStyle(
                    showsLikedOnly
                        ? SAITColors.primary
                        : SAITColors.secondaryText
                )
                .frame(width: 44, height: 44)
                .background(SAITColors.lightBlue)
                .clipShape(Circle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("좋아요한 장소만 보기")
            .accessibilityValue(showsLikedOnly ? "켬" : "끔")

            // MARK: - Add Place

            Button(action: onAddPlace) {
                Image(systemName: "plus")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(SAITColors.primary)
                    .frame(width: 44, height: 44)
                    .background(SAITColors.lightBlue)
                    .clipShape(Circle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("장소 추가")
        }
    }
    
}

// MARK: - Preview

private struct PlaceHeaderPreview: View {

    @State private var showsLikedOnly = false

    var body: some View {
        PlaceHeaderView(
            showsLikedOnly: $showsLikedOnly,
            onAddPlace: {
                print("장소 추가 버튼 선택")
            }
        )
        .padding(20)
        .background(SAITColors.background)
    }
}

#Preview {
    PlaceHeaderPreview()
}
