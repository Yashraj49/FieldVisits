//
//  VisitTransport.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

/// Sends visits through a transport that supports simulating offline behavior.
@MainActor
protocol VisitTransport: AnyObject {
    var isOffline: Bool { get set }

    func send(_ ids: Set<Visit.ID>) async throws -> Set<Visit.ID>
}
