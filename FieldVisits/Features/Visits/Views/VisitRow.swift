//
//  VisitRow.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

import SwiftUI

struct VisitRow: View {
    @Environment(\.dynamicTypeSize) private var typeSize
    let visit: Visit

    var body: some View {
        let layout = typeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: Theme.compact))
            : AnyLayout(HStackLayout(alignment: .firstTextBaseline, spacing: Theme.gap))

        VStack(alignment: .leading, spacing: Theme.gap) {
            layout {
                Text(visit.shopName)
                    .font(Theme.shop)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text(visit.createdAt, format: .dateTime.hour().minute())
                    .font(Theme.status.monospacedDigit())
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: true, vertical: false)
            }
            if !visit.note.isEmpty {
                Text(visit.note)
                    .font(Theme.metadata)
                    .foregroundStyle(.secondary)
            }
            layout {
                Text(visit.outcome.title)
                    .padding(.horizontal, Theme.gap)
                    .padding(.vertical, Theme.compact)
                    .background(.quaternary, in: .capsule)
                    .frame(maxWidth: .infinity, alignment: .leading)
                HStack(spacing: Theme.compact) {
                    Image(systemName: visit.isSynced ? AppConstants.Symbols.synced : AppConstants.Symbols.pending)
                        .accessibilityHidden(true)
                    Text(visit.isSynced ? AppConstants.Visits.synced : AppConstants.Visits.waiting)
                }
                .foregroundStyle(visit.isSynced ? .secondary : .primary)
            }
            .font(Theme.status)
        }
        .padding(.vertical, Theme.compact)
        .accessibilityElement(children: .combine)
    }
}
