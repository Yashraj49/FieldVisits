//
//  Theme.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

import SwiftUI

enum Theme {
    static let accent: Color = .primary
    static let cardBackground = Color(uiColor: .secondarySystemGroupedBackground)
    static let title = Font.system(.title, design: .rounded, weight: .bold)
    static let shop = Font.system(.headline, design: .rounded)
    static let metadata = Font.subheadline
    static let status = Font.footnote.weight(.medium)
    static let compact: CGFloat = 5
    static let gap: CGFloat = 10
    static let cardSpacing: CGFloat = 12
    static let cardInset: CGFloat = 16
    static let cardRadius: CGFloat = 18
    static let pageInset: CGFloat = 20
    static let skeletonHeight: CGFloat = 12
    static let skeletonTitleWidth: CGFloat = 144
    static let skeletonDetailWidth: CGFloat = 96
    static let skeletonCount = 3
    static let shimmerDuration = 1.4
    static let shimmerOpacity = 0.16
}
