//
//  VisitStoreTests.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

import Foundation
import Testing
@testable import FieldVisits

@MainActor
struct VisitStoreTests {
    @Test("The form saves a visit that is still pending after reopening")
    func savesAndRestoresPendingVisit() async throws {
        let url = try temporaryLedger()
        defer { try? FileManager.default.removeItem(at: url.deletingLastPathComponent()) }
        let form = VisitFormViewModel(store: await loadedStore(at: url))
        form.shopName = "  Corner Shop  "
        form.outcome = .followUp
        form.note = "Call again"

        try #require(form.save())

        let reopened = await loadedStore(at: url)
        let visit = try #require(reopened.visits.first)
        #expect(visit.shopName == "Corner Shop")
        #expect(visit.outcome == .followUp)
        #expect(visit.note == "Call again")
        #expect(!visit.isSynced)
    }

    @Test("An offline failure keeps the visit pending and a retry persists the acknowledgement")
    func failedSyncRemainsPendingThenRetries() async throws {
        let url = try temporaryLedger()
        defer { try? FileManager.default.removeItem(at: url.deletingLastPathComponent()) }
        let store = await loadedStore(at: url)
        let transport = LocalVisitTransport()
        let sync = VisitSyncService(store: store, transport: transport)
        let visit = Visit(shopName: "Market", outcome: .noSale, note: "")
        try store.append(visit)
        transport.isOffline = true

        await #expect(throws: URLError(.notConnectedToInternet)) { try await sync.sync() }
        let pending = await loadedStore(at: url)
        #expect(pending.visits == [visit])

        transport.isOffline = false
        try await sync.sync()

        let reopened = await loadedStore(at: url)
        let restored = try #require(reopened.visits.first)
        #expect(restored.id == visit.id)
        #expect(restored.isSynced)
    }

    @Test("Visits are grouped by local day, newest first")
    func groupsVisitsByDay() async throws {
        let url = try temporaryLedger()
        defer { try? FileManager.default.removeItem(at: url.deletingLastPathComponent()) }
        let store = await loadedStore(at: url)
        let sync = VisitSyncService(store: store, transport: LocalVisitTransport())
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: .now)
        let yesterday = try #require(calendar.date(byAdding: .day, value: -1, to: today))
        let earlier = try #require(calendar.date(byAdding: .hour, value: 8, to: today))
        let later = try #require(calendar.date(byAdding: .hour, value: 12, to: today))
        try store.append(Visit(shopName: "Older", outcome: .noSale, note: "", createdAt: yesterday))
        try store.append(Visit(shopName: "Morning", outcome: .followUp, note: "", createdAt: earlier))
        try store.append(Visit(shopName: "Noon", outcome: .orderPlaced, note: "", createdAt: later))

        let model = VisitsViewModel(store: store, syncService: sync)

        #expect(model.visitDays == [today, yesterday])
        #expect(model.visits(on: today).map(\.shopName) == ["Noon", "Morning"])
        #expect(model.visits(on: yesterday).map(\.shopName) == ["Older"])
    }

    private func loadedStore(at url: URL) async -> VisitStore {
        let store = VisitStore(fileURL: url)
        await store.load()
        return store
    }

    private func temporaryLedger() throws -> URL {
        let directory = FileManager.default.temporaryDirectory.appending(path: UUID().uuidString)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        return directory.appending(path: "visits.json")
    }
}
