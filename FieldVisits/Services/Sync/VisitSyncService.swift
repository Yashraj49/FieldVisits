//
//  VisitSyncService.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

import Foundation
import Observation

/// Sends pending visits and persists the acknowledgements.
@MainActor @Observable
final class VisitSyncService: VisitSyncing {
    private(set) var isSyncing = false
    private let store: any VisitStoring
    private let transport: any VisitTransport

    init(store: any VisitStoring, transport: any VisitTransport) {
        self.store = store
        self.transport = transport
    }

    var isOffline: Bool {
        get { transport.isOffline }
        set { transport.isOffline = newValue }
    }

    func sync() async throws {
        guard !isSyncing else { return }
        let pendingIDs = Set(store.visits.lazy.filter { !$0.isSynced }.map(\.id))
        guard !pendingIDs.isEmpty else { return }

        isSyncing = true
        defer { isSyncing = false }

        let acknowledgedIDs = try await transport.send(pendingIDs)
        try Task.checkCancellation()
        try store.markSynced(acknowledgedIDs)
    }
}
