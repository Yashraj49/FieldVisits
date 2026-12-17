//
//  VisitsViewModel.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

import Foundation
import Observation

/// Groups visits by day and coordinates foreground retries.
@MainActor @Observable
final class VisitsViewModel: VisitsViewModeling {
    private let store: any VisitStoring
    private let syncService: any VisitSyncing
    var errorMessage: String?

    init(store: any VisitStoring, syncService: any VisitSyncing) {
        self.store = store
        self.syncService = syncService
    }

    var isLoading: Bool { store.isLoading }
    var loadErrorMessage: String? {
        store.loadError.map { String(localized: AppConstants.Visits.loadError($0.localizedDescription)) }
    }

    var canLogVisit: Bool { !isLoading && store.loadError == nil }

    func load() async {
        await store.load()
    }

    var isSyncing: Bool { syncService.isSyncing }
    var pendingCount: Int { store.visits.count { !$0.isSynced } }
    var isOffline: Bool {
        get { syncService.isOffline }
        set { syncService.isOffline = newValue }
    }

    var visitDays: [Date] {
        let calendar = Calendar.current
        return Set(store.visits.map { calendar.startOfDay(for: $0.createdAt) }).sorted(by: >)
    }

    func visits(on date: Date) -> [Visit] {
        store.visits
            .filter { Calendar.current.isDate($0.createdAt, inSameDayAs: date) }
            .sorted { $0.createdAt > $1.createdAt }
    }

    private func retry() async {
        do {
            try await syncService.sync()
        } catch is CancellationError {
            // The foreground task is cancelled when the scene leaves the foreground.
        } catch let error as URLError where error.code == .notConnectedToInternet {
            // Keep the visit in the durable queue until the next attempt.
        } catch {
            errorMessage = String(localized: AppConstants.Visits.syncError(error.localizedDescription))
        }
    }

    func retryWhileActive() async {
        while !Task.isCancelled && !isOffline && pendingCount > 0 {
            await retry()
            do {
                try await Task.sleep(for: AppConstants.Sync.retryInterval)
            } catch {
                return
            }
        }
    }
}
