<!--
  README.md
  FieldVisits

  Created by Yashraj Jadhav on 17/12/2026.
-->

# Field Visits

A small offline-first iOS app for recording shop visits. A visit is written atomically to the app's Application Support directory before the form closes. Visits are grouped by date and show their individual sync status; pending visits from all days are retried.

## Run

Open `FieldVisits.xcodeproj` in Xcode 27.2 or later, select an iOS 27 simulator, and press Run. Or build from the project directory with:

```sh
xcodebuild -project FieldVisits.xcodeproj -scheme FieldVisits -destination 'generic/platform=iOS Simulator' build
```

To run on a physical iPhone, open the **FieldVisits** app target’s **Signing & Capabilities** pane. Keep **Automatically manage signing** enabled and choose your development team. Then select the connected iPhone and press Run.

To exercise retry, open **Sync options** in the toolbar and turn on **Simulate offline**, save a visit, and check that its status is **Waiting to sync**. Turn offline mode off to retry. Restarting the app reloads saved visits and retries any pending visits with the demo transport online. The local stub marks visits synced after a short delay; it does not send data to a server. Retries run while the app is active, on launch and every 15 seconds, and can also be triggered manually.

Run tests in Xcode with Product → Test, or use `xcodebuild test` with an available simulator destination.

## Architecture

The SwiftUI views bind to one observable view model per screen. `VisitFormViewModel` validates and saves the draft. `VisitsViewModel` groups visits by day and handles retry actions. Both use the same `VisitStore` ledger. `VisitSyncService` sends the pending IDs through `LocalVisitTransport` and records acknowledgements. `FieldVisitsApp` creates the shared services and injects them through protocols. The screens bind to their view model protocols.

## Screenshots

| Empty state | Loading | Log a visit | Offline, waiting to sync | Synced |
| --- | --- | --- | --- | --- |
| ![Empty state](Screenshots/empty-light.png) | ![Loading](Screenshots/loading-light.png) | ![Visit form](Screenshots/form-dark.png) | ![Pending visit](Screenshots/pending-dark.png) | ![Synced visit](Screenshots/synced-dark.png) |

[Dark loading](Screenshots/loading-dark.png) · [Offline empty state](Screenshots/empty-offline-dark.png) · [Light synced state](Screenshots/synced-light.png)

## Interface

The primary visit action uses SwiftUI’s Liquid Glass button style in a bottom safe area bar. The visit form uses the system’s modal toolbar for Cancel and Save. The list and form use standard surfaces for reading and editing.

## Next steps

Replace the stub with an authenticated, idempotent API keyed by visit ID, add exponential backoff and connectivity awareness, and use a background task for retries when the app is suspended. Add migration and recovery for the local store, plus photo capture if needed.
