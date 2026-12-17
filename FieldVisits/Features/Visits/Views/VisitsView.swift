//
//  VisitsView.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

import SwiftUI

struct VisitsView<Model: VisitsViewModeling, FormModel: VisitFormViewModeling>: View {
    @Environment(\.scenePhase) private var scenePhase
    @Bindable var model: Model
    let makeVisitForm: () -> FormModel
    @State private var showingForm = false
    @State private var retryID = UUID()

    private var shouldSync: Bool {
        scenePhase == .active && !model.isOffline && model.pendingCount > 0
    }

    var body: some View {
        NavigationStack {
            TimelineView(.everyMinute) { _ in
                let days = model.visitDays

                Group {
                    if days.isEmpty && !model.isLoading && model.loadErrorMessage == nil {
                        emptyState
                    } else {
                        List {
                            if model.isOffline || model.pendingCount > 0 {
                                Section {
                                    SyncStatusView(model: model, retry: requestRetry)
                                }
                            }
                            if model.isLoading {
                                Section {
                                    VisitLoadingView()
                                        .listRowBackground(Color.clear)
                                }
                            } else if let message = model.loadErrorMessage {
                                Section {
                                    ContentUnavailableView(
                                        AppConstants.Visits.loadErrorTitle,
                                        systemImage: AppConstants.Symbols.storageError,
                                        description: Text(message)
                                    )
                                }
                            }
                            ForEach(days, id: \.self) { day in
                                Section {
                                    ForEach(model.visits(on: day)) { visit in
                                        VisitRow(visit: visit)
                                            .padding(Theme.cardInset)
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .background(Theme.cardBackground, in: .rect(cornerRadius: Theme.cardRadius))
                                            .listRowBackground(Color.clear)
                                            .listRowInsets(EdgeInsets(
                                                top: Theme.compact, leading: .zero,
                                                bottom: Theme.compact, trailing: .zero
                                            ))
                                            .listRowSeparator(.hidden)
                                    }
                                } header: {
                                    Text(day, format: .dateTime.weekday(.wide).day().month(.wide).year())
                                        .font(Theme.metadata.weight(.semibold))
                                        .foregroundStyle(.primary)
                                        .textCase(nil)
                                        .listRowInsets(EdgeInsets())
                                }
                            }
                        }
                        .listStyle(.insetGrouped)
                        .listSectionSpacing(Theme.cardSpacing)
                        .contentMargins(.horizontal, Theme.pageInset, for: .scrollContent)
                        .contentMargins(.top, Theme.cardSpacing, for: .scrollContent)
                    }
                }
                .safeAreaBar(edge: .top) {
                    HStack(spacing: Theme.gap) {
                        title
                        Spacer(minLength: .zero)
                        Menu {
                            Toggle(AppConstants.SyncStatus.simulateOffline, isOn: $model.isOffline)
                        } label: {
                            Label(AppConstants.SyncStatus.options, systemImage: AppConstants.Symbols.cloud)
                                .labelStyle(.iconOnly)
                        }
                        .buttonStyle(.glass)
                    }
                    .padding(.horizontal, Theme.pageInset)
                    .padding(.vertical, Theme.gap)
                }
            }
            .toolbar(.hidden, for: .navigationBar)
            .safeAreaBar(edge: .bottom) {
                Button(action: openForm) {
                    Label(AppConstants.Visits.logVisit, systemImage: AppConstants.Symbols.add)
                        .font(Theme.shop)
                        .padding(.horizontal, Theme.cardInset)
                }
                .buttonStyle(.glass)
                .controlSize(.large)
                .disabled(!model.canLogVisit)
                .padding()
            }
            .sheet(isPresented: $showingForm) {
                VisitFormView(model: makeVisitForm())
            }
            .alert(AppConstants.Visits.errorTitle, item: $model.errorMessage) { _ in } message: { message in
                Text(message)
            }
            .task { await model.load() }
            .task(id: shouldSync ? retryID : nil) {
                if shouldSync { await model.retryWhileActive() }
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: Theme.cardSpacing) {
            if model.isOffline {
                SyncStatusView(model: model, retry: requestRetry)
                    .padding(Theme.cardInset)
                    .background(Theme.cardBackground, in: .rect(cornerRadius: Theme.cardRadius))
            }
            GeometryReader { geometry in
                ScrollView {
                    ContentUnavailableView(
                        AppConstants.Visits.emptyTitle, systemImage: AppConstants.Symbols.storefront,
                        description: Text(AppConstants.Visits.emptyMessage)
                    )
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity)
                    .frame(minHeight: geometry.size.height)
                }
                .scrollBounceBehavior(.basedOnSize)
            }
        }
        .padding(.horizontal, Theme.pageInset)
        .background(Color(uiColor: .systemGroupedBackground))
    }

    private var title: some View {
        Text(AppConstants.Visits.title)
            .font(Theme.title)
            .accessibilityAddTraits(.isHeader)
    }

    private func openForm() {
        showingForm = true
    }

    private func requestRetry() {
        retryID = UUID()
    }
}
