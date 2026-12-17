//
//  SyncStatusView.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

import SwiftUI

struct SyncStatusView<Model: VisitsViewModeling>: View {
    let model: Model
    let retry: () -> Void

    var body: some View {
        HStack(spacing: Theme.cardSpacing) {
            Image(systemName: model.isOffline ? AppConstants.Symbols.offlineCloud : AppConstants.Symbols.cloud)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: Theme.compact) {
                if model.isOffline {
                    Text(AppConstants.SyncStatus.offline)
                        .font(.subheadline.weight(.semibold))
                }
                if model.pendingCount > 0 {
                    Text(AppConstants.SyncStatus.waiting(count: model.pendingCount))
                        .font(Theme.metadata)
                        .foregroundStyle(model.isOffline ? .secondary : .primary)
                }
            }
            Spacer(minLength: Theme.compact)
            if model.isSyncing {
                ProgressView().accessibilityLabel(Text(AppConstants.SyncStatus.syncing))
            } else if !model.isOffline {
                Button(AppConstants.SyncStatus.retry, action: retry)
                    .buttonStyle(.bordered)
                    .tint(Theme.accent)
            }
        }
        .padding(.vertical, Theme.compact)
    }
}
