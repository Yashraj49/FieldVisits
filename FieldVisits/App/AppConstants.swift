//
//  AppConstants.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

import Foundation

enum AppConstants {
    enum Storage {
        static let ledgerFilename = "visits.json"
    }

    enum Sync {
        static let demoLatency: Duration = .milliseconds(500)
        static let retryInterval: Duration = .seconds(15)
    }

    enum Visits {
        static let title: LocalizedStringResource = "Visits"
        static let logVisit: LocalizedStringResource = "Log a visit"
        static let loading: LocalizedStringResource = "Loading visits"
        static let loadErrorTitle: LocalizedStringResource = "Couldn’t load visits"
        static let emptyTitle: LocalizedStringResource = "No visits yet"
        static let emptyMessage: LocalizedStringResource = "Shop visits you log will appear here."
        static let synced: LocalizedStringResource = "Synced"
        static let waiting: LocalizedStringResource = "Waiting to sync"
        static let errorTitle: LocalizedStringResource = "Something went wrong"

        static func loadError(_ detail: String) -> LocalizedStringResource {
            "Could not read saved visits. \(detail)"
        }

        static func syncError(_ detail: String) -> LocalizedStringResource {
            "Could not update sync status. \(detail)"
        }
    }

    enum SyncStatus {
        static let options: LocalizedStringResource = "Sync options"
        static let offline: LocalizedStringResource = "Offline mode is on"
        static let syncing: LocalizedStringResource = "Syncing visits"
        static let retry: LocalizedStringResource = "Retry"
        static let simulateOffline: LocalizedStringResource = "Simulate offline"

        static func waiting(count: Int) -> LocalizedStringResource {
            "\(count) waiting to sync"
        }
    }

    enum Form {
        static let shop: LocalizedStringResource = "Shop"
        static let shopName: LocalizedStringResource = "Shop name"
        static let outcome: LocalizedStringResource = "Outcome"
        static let chooseOutcome: LocalizedStringResource = "Choose an outcome"
        static let note: LocalizedStringResource = "Notes (optional)"
        static let notePrompt: LocalizedStringResource = "What should you remember?"
        static let offlineExplanation: LocalizedStringResource = "Visits are saved on this device."
        static let cancel: LocalizedStringResource = "Cancel"
        static let save: LocalizedStringResource = "Save"
        static let errorTitle: LocalizedStringResource = "Could not save visit"
        static let noteLines = 3...6
    }

    enum Outcomes {
        static let orderPlaced: LocalizedStringResource = "Order placed"
        static let followUp: LocalizedStringResource = "Follow up"
        static let noSale: LocalizedStringResource = "No sale"
    }

    enum Symbols {
        static let storageError = "exclamationmark.folder"
        static let storefront = "storefront"
        static let add = "plus"
        static let synced = "checkmark.circle.fill"
        static let pending = "clock"
        static let cloud = "icloud"
        static let offlineCloud = "icloud.slash"
    }
}
