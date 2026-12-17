//
//  VisitStoring.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

/// Access to the on-device visit ledger.
@MainActor
protocol VisitStoring {
    var visits: [Visit] { get }
    var loadError: (any Error)? { get }

    var isLoading: Bool { get }

    func load() async
    func append(_ visit: Visit) throws
    func markSynced(_ ids: Set<Visit.ID>) throws
}
