//
//  VisitsViewModeling.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

import Foundation
import Observation

/// Observable state and actions for the visits screen.
@MainActor
protocol VisitsViewModeling: AnyObject, Observable {
    var errorMessage: String? { get set }
    var isLoading: Bool { get }
    var loadErrorMessage: String? { get }
    var canLogVisit: Bool { get }
    var isSyncing: Bool { get }
    var pendingCount: Int { get }
    var isOffline: Bool { get set }

    var visitDays: [Date] { get }

    func load() async
    func visits(on date: Date) -> [Visit]
    func retryWhileActive() async
}
