//
//  Visit.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

import Foundation

struct Visit: Codable, Identifiable, Equatable, Sendable {
    let id: UUID
    let shopName: String
    let outcome: Outcome
    let note: String
    let createdAt: Date
    var isSynced: Bool

    init(shopName: String, outcome: Outcome, note: String, createdAt: Date = .now) {
        id = UUID()
        self.shopName = shopName
        self.outcome = outcome
        self.note = note
        self.createdAt = createdAt
        isSynced = false
    }
}
