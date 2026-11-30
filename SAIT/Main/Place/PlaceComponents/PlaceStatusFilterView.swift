//
//  PlaceStatusFilterView.swift
//  SAIT
//
//  Created by 이머영 on 11/30/26.
//

import SwiftUI

struct PlaceStatusFilterView: View {

    // MARK: - Properties

    @Binding var selectedStatus: PlaceStatus?

    // MARK: - Body

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {

                statusButton(
                    title: "전체",
                    status: nil
                )

                ForEach(PlaceStatus.allCases) { status in
                    statusButton(
                        title: status.title,
                        status: status
                    )
                }
            }
        }
    }
    
}

// MARK: - Components

private extension PlaceStatusFilterView {

    func statusButton(
        title: String,
        status: PlaceStatus?
    ) -> some View {

        let isSelected = selectedStatus == status

        return Button {
            selectedStatus = status
        } label: {
            Text(title)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(
                    isSelected ? .white : SAITColors.secondaryText
                )
                .padding(.horizontal, 16)
                .frame(minHeight: 36)
                .background {
                    Capsule()
                        .fill(
                            isSelected
                                ? SAITColors.primary
                                : SAITColors.cardBackground
                        )
                }
                .overlay {
                    Capsule()
                        .strokeBorder(
                            isSelected ? Color.clear : SAITColors.border,
                            lineWidth: 1
                        )
                }
                .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
    
}

// MARK: - Preview

private struct PlaceStatusFilterPreview: View {

    @State private var selectedStatus: PlaceStatus? = nil

    var body: some View {
        PlaceStatusFilterView(
            selectedStatus: $selectedStatus
        )
        .padding(20)
        .background(SAITColors.background)
    }
    
}

#Preview {
    PlaceStatusFilterPreview()
}
