//
//  VisitLoadingView.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

import SwiftUI

struct VisitLoadingView: View {
    var body: some View {
        VStack(spacing: Theme.cardSpacing) {
            ForEach(0..<Theme.skeletonCount, id: \.self) { _ in
                VStack(alignment: .leading, spacing: Theme.gap) {
                    bar(width: Theme.skeletonTitleWidth)
                    bar(width: Theme.skeletonDetailWidth)
                }
                .shimmer()
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(Theme.cardInset)
                .background(Theme.cardBackground, in: .rect(cornerRadius: Theme.cardRadius))
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(AppConstants.Visits.loading))
    }

    private func bar(width: CGFloat) -> some View {
        Capsule()
            .fill(.quaternary)
            .frame(width: width, height: Theme.skeletonHeight)
    }
}
