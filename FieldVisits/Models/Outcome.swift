//
//  Outcome.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

import Foundation

enum Outcome: String, Codable, CaseIterable, Identifiable, Sendable {
    case orderPlaced = "Order placed"
    case followUp = "Follow up"
    case noSale = "No sale"
    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .orderPlaced: AppConstants.Outcomes.orderPlaced
        case .followUp: AppConstants.Outcomes.followUp
        case .noSale: AppConstants.Outcomes.noSale
        }
    }
}
