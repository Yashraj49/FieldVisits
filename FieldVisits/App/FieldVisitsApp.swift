//
//  FieldVisitsApp.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

import SwiftUI

@main
struct FieldVisitsApp: App {
    @State private var visitsModel: VisitsViewModel
    private let store: any VisitStoring

    init() {
        let fileURL = URL.applicationSupportDirectory.appending(path: AppConstants.Storage.ledgerFilename)
        let store = VisitStore(fileURL: fileURL)
        let syncService = VisitSyncService(store: store, transport: LocalVisitTransport())
        self.store = store
        _visitsModel = State(initialValue: VisitsViewModel(store: store, syncService: syncService))
    }

    var body: some Scene {
        WindowGroup {
            VisitsView(model: visitsModel, makeVisitForm: makeVisitForm)
        }
    }

    private func makeVisitForm() -> some VisitFormViewModeling {
        VisitFormViewModel(store: store)
    }
}
