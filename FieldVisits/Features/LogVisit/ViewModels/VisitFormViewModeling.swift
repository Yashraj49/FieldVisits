//
//  VisitFormViewModeling.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

import Observation

/// Observable draft and save action for the visit form.
@MainActor
protocol VisitFormViewModeling: AnyObject, Observable {
    var shopName: String { get set }
    var outcome: Outcome? { get set }
    var note: String { get set }
    var errorMessage: String? { get set }
    var canSave: Bool { get }

    func save() -> Bool
}
