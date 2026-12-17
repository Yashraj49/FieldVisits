//
//  ShimmerModifier.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

import SwiftUI

private struct ShimmerModifier: ViewModifier {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.layoutDirection) private var layoutDirection
    @State private var startedAt = Date.now

    let isActive: Bool

    private var shouldAnimate: Bool { isActive && !reduceMotion }

    func body(content: Content) -> some View {
        content
            .overlay {
                if shouldAnimate {
                    TimelineView(.animation) { context in
                        let elapsed = max(0, context.date.timeIntervalSince(startedAt))
                        let progress = elapsed.truncatingRemainder(dividingBy: Theme.shimmerDuration)
                            / Theme.shimmerDuration
                        GeometryReader { geometry in
                            let direction: CGFloat = layoutDirection == .leftToRight ? 1 : -1
                            LinearGradient(
                                colors: [.clear, .primary.opacity(Theme.shimmerOpacity), .clear],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                            .offset(x: direction * geometry.size.width * (2 * progress - 1))
                        }
                    }
                    .mask { content }
                    .allowsHitTesting(false)
                    .accessibilityHidden(true)
                }
            }
    }
}

extension View {
    /// Sweeps a highlight across this view while active, honoring Reduce Motion.
    func shimmer(isActive: Bool = true) -> some View {
        modifier(ShimmerModifier(isActive: isActive))
    }
}
