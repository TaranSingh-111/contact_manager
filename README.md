# Contact Manager App

An offline-first Flutter contact manager built with **BLoC**, **Drift (SQLite)**, **Dio**, **Freezed**, and **Workmanager**. It fetches paginated contacts from the [DummyJSON Users API](https://dummyjson.com/users), stores them locally as the single source of truth, and supports offline create/update/delete operations with background sync.

## Features

* **Offline-First Storage:** Uses Drift (`contacts_db`) as the single source of truth so contacts load immediately without internet access.


* **Paginated Remote Sync:** Fetches users via Dio from `[https://dummyjson.com/users](https://dummyjson.com/users)` with `limit`, `skip`, and `select` query parameters.


* **Full CRUD Support:** View, add, edit, and delete contacts locally with `ContactDetailsPage` and `ContactFormScreen`.


* **Background Synchronization:** Uses `workmanager` to run periodic syncs every 15 minutes (when connected) and optional one-off syncs after offline edits.


* **Sync Queue Tracking & UI:** Tracks unsynced changes (`is_synced = 0`) in Drift and displays live queued/syncing/synced status via `SyncStatusBanner` with manual retry support.


* **Error Guarding:** Maps `SqliteException` and `DriftWrappedException` codes cleanly to `ContactException` inside the local data source.



## Tech Stack

* **Framework:** Flutter
* **State Management:** `flutter_bloc`
* **Networking:** `dio`
* **Local Database:** `drift`, `drift_flutter`, `sqlite3`
* **Background Tasks:** `workmanager`
* **Code Generation / Models:** `freezed`, `freezed_annotation`, `json_annotation`, `json_serializable`, `build_runner`



## Project Structure

```text
lib/
├── core/
│   ├── background/
│   │   └── contact_sync_worker.dart      # Workmanager callbackDispatcher & task scheduling
│   └── exceptions/
│       └── contact_exception.dart        # Domain/storage exception wrapper
├── data/
│   ├── database/
│   │   ├── contact_database.dart         # Drift database setup & migrations
│   │   └── contact_schema.drift          # SQLite schema definition
│   ├── datasources/
│   │   ├── contact_local_data_source.dart  # Drift CRUD, watch streams & error guards
│   │   └── contact_remote_data_source.dart # Dio DummyJSON API client
│   ├── mappers/
│   │   └── contact_mapper.dart           # Extension mappers (toEntity / toModel)
│   ├── models/
│   │   └── contact_model.dart            # Freezed + JSON serializable API/DB model
│   └── repositories/
│       └── contact_repo_impl.dart        # Coordinates local & remote data sources
├── domain/
│   ├── entities/
│   │   └── contact.dart                  # Freezed domain entity
│   └── repositories/
│       └── contact_repo.dart             # Abstract repository contract
├── presentation/
│   ├── bloc/
│   │   ├── contact_bloc.dart
│   │   ├── contact_event.dart
│   │   └── contact_state.dart
│   ├── screens/
│   │   ├── homescreen.dart               # Paginated list, pull-to-refresh & sync banner
│   │   ├── contact_details_page.dart     # Contact details with edit/delete actions
│   │   └── contact_form_screen.dart      # Add/edit contact form
│   └── widgets/
│       └── sync_status_banner.dart       # Displays queued / syncing / synced status
└── main.dart                             # App entry point, DI & Workmanager init[cite: 1, 2, 3]

```

## Database Schema

Defined in `contact_schema.drift`:

```sql
CREATE TABLE contacts (
    id INTEGER NOT NULL PRIMARY KEY,
    remote_id INTEGER UNIQUE,
    first_name TEXT,
    last_name TEXT,
    email TEXT,
    phone TEXT,
    is_synced INTEGER NOT NULL DEFAULT 1,
    updated_at INTEGER,
    deleted_at INTEGER
) AS ContactRow;

```

* `is_synced` tracks offline edits (`0` = pending sync, `1` = synced) so remote pulls do not overwrite local unsynced changes.


* `updated_at` stores epoch milliseconds for change tracking.



## Getting Started

1. **Install dependencies:**
```bash
flutter pub get

```


2. **Generate Freezed, JSON, and Drift code:**
```bash
dart run build_runner build --delete-conflicting-outputs

```


3. **Run static analysis:**
```bash
flutter analyze

```


4. **Launch the app:**
```bash
flutter run

```



## Background Sync Configuration

`initWorkmanager()` is called inside `main()` before `runApp(...)`:

* **Periodic Sync:** Runs `syncContactsTask` every **15 minutes** (Android minimum interval) when `NetworkType.connected` is met, using `ExistingPeriodicWorkPolicy.keep`.
* **One-Off Sync:** `scheduleOneOffContactSync()` can be triggered after offline add/edit/delete operations using `ExistingWorkPolicy.replace`.
