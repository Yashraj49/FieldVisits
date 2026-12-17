//
//  VisitStore.swift
//  FieldVisits
//
//  Created by Yashraj Jadhav on 17/12/2026.
//

import Foundation
import Observation

/// The on-device visit ledger. Changes are published only after the file is committed.
@MainActor @Observable
final class VisitStore: VisitStoring {
    private(set) var visits: [Visit] = []
    private(set) var loadError: (any Error)?
    private(set) var isLoading = true
    private var isReading = false
    private let fileURL: URL

    init(fileURL: URL) {
        self.fileURL = fileURL
    }

    func load() async {
        guard isLoading, !isReading else { return }
        isReading = true
        defer {
            isLoading = false
            isReading = false
        }
        do {
            visits = try await Self.readLedger(at: fileURL)
        } catch let error as CocoaError where error.code == .fileReadNoSuchFile {
            // First launch starts with an empty ledger.
        } catch {
            loadError = error
        }
    }

    @concurrent
    nonisolated private static func readLedger(at url: URL) async throws -> [Visit] {
        try JSONDecoder().decode([Visit].self, from: Data(contentsOf: url))
    }

    /// Appends a visit after saving it to disk.
    func append(_ visit: Visit) throws {
        try persist(visits + [visit])
    }

    /// Records acknowledgements without changing visits created during the request.
    func markSynced(_ ids: Set<Visit.ID>) throws {
        var updated = visits
        for index in updated.indices where ids.contains(updated[index].id) {
            updated[index].isSynced = true
        }
        try persist(updated)
    }

    private func persist(_ updated: [Visit]) throws {
        if let loadError { throw loadError }
        guard !isLoading else { throw CocoaError(.fileWriteUnknown) }
        try FileManager.default.createDirectory(
            at: fileURL.deletingLastPathComponent(),
            withIntermediateDirectories: true
        )
        try JSONEncoder().encode(updated).write(to: fileURL, options: .atomic)
        visits = updated
    }
}
