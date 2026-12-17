//
//  VisitFormViewModel.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

import Foundation
import Observation

/// Owns a single visit draft and validates it before saving.
@MainActor @Observable
final class VisitFormViewModel: VisitFormViewModeling {
    var shopName = ""
    var outcome: Outcome?
    var note = ""
    var errorMessage: String?
    private let store: any VisitStoring

    init(store: any VisitStoring) {
        self.store = store
    }

    var canSave: Bool { !trimmedShopName.isEmpty && outcome != nil }

    func save() -> Bool {
        guard let outcome, !trimmedShopName.isEmpty else { return false }
        do {
            try store.append(Visit(
                shopName: trimmedShopName,
                outcome: outcome,
                note: note.trimmingCharacters(in: .whitespacesAndNewlines)
            ))
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }

    private var trimmedShopName: String {
        shopName.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
