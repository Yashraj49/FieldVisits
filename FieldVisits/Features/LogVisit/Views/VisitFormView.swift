//
//  VisitFormView.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

import SwiftUI

struct VisitFormView<Model: VisitFormViewModeling>: View {
    @Environment(\.dismiss) private var dismiss
    @State private var model: Model

    init(model: Model) {
        _model = State(initialValue: model)
    }

    var body: some View {
        @Bindable var draft = model

        NavigationStack {
            Form {
                Section {
                    TextField(AppConstants.Form.shopName, text: $draft.shopName)
                        .textInputAutocapitalization(.words)
                } header: {
                    Text(AppConstants.Form.shop)
                }
                Section {
                    Picker(selection: $draft.outcome) {
                        Text(AppConstants.Form.chooseOutcome).tag(nil as Outcome?)
                        ForEach(Outcome.allCases) { outcome in
                            Text(outcome.title).tag(outcome)
                        }
                    } label: {
                        Text(AppConstants.Form.outcome)
                    }
                    .pickerStyle(.menu)
                    .tint(Theme.accent)
                }
                Section {
                    TextField(AppConstants.Form.notePrompt, text: $draft.note, axis: .vertical)
                        .lineLimit(AppConstants.Form.noteLines)
                        .accessibilityLabel(Text(AppConstants.Form.note))
                } header: {
                    Text(AppConstants.Form.note)
                } footer: {
                    Text(AppConstants.Form.offlineExplanation)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(AppConstants.Visits.logVisit)
                        .font(Theme.shop)
                        .accessibilityAddTraits(.isHeader)
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button(AppConstants.Form.cancel, role: .cancel) { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(AppConstants.Form.save, role: .confirm, action: save)
                        .tint(Theme.accent)
                        .disabled(!model.canSave)
                }
            }
            .alert(AppConstants.Form.errorTitle, item: $draft.errorMessage) { _ in } message: { message in
                Text(message)
            }
        }
    }

    private func save() {
        if model.save() { dismiss() }
    }
}
