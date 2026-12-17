//
//  VisitSyncing.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

/// Controls sync attempts and exposes their current state.
@MainActor
protocol VisitSyncing: AnyObject {
    var isSyncing: Bool { get }
    var isOffline: Bool { get set }

    func sync() async throws
}
