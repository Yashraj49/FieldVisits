//
//  LocalVisitTransport.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

import Foundation
import Observation

/// A predictable transport for demonstrating offline failures without a backend.
@MainActor @Observable
final class LocalVisitTransport: VisitTransport {
    var isOffline = false

    func send(_ ids: Set<Visit.ID>) async throws -> Set<Visit.ID> {
        guard !isOffline else { throw URLError(.notConnectedToInternet) }
        try await Task.sleep(for: AppConstants.Sync.demoLatency)
        guard !isOffline else { throw URLError(.notConnectedToInternet) }
        return ids
    }
}
