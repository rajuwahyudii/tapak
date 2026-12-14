## Unreleased

**Copy as cURL**
- `CurlExporter.toCurl(tx)` — turns any captured request into a ready-to-run, shell-safe `curl` command (headers, JSON/string/byte bodies, Dio `FormData` as `-F` fields)
- `redactHeaders: true` masks `Authorization`, `Cookie`, `X-Api-Key` and similar headers before sharing
- Inspector UI: **Copy as cURL** in the detail screen `⋮` menu and in the long-press request sheet

## 0.2.3

**Bug Fixes**
- Fixed a `HeroController` assertion when `TapakOverlay` is placed inside `MaterialApp.builder`: the inspector's nested `Navigator` is now wrapped in `HeroControllerScope.none` so it no longer shares the app's `HeroController`

## 0.2.2

**Bug Fixes**
- Fixed `RangeError: Value not in range` in `BodyViewer` JSON syntax highlighting caused by an unescaped bracket in the string-matching regex (`[^"\\]|\\.`)

**Dependencies**
- Widened dependency constraints in `pubspec.yaml` to `dio: ^5.2.0` and `http: ^1.0.0` for broader compatibility

## 0.2.0

**QA Date Simulation**
- `TapakSimulatedDateConfig` — configure how a simulated date is injected into outgoing requests (`headerName`, `queryParamName`, custom `format`)
- `TapakStore.instance.simulatedDate` / `simulatedDateConfig` — set a simulated date once and apply it to every outgoing request without modifying the device clock
- `TapakInterceptor` (Dio) injects the simulated date into headers and/or query parameters
- `TapakHttpClient` (`http`) injects the simulated date into headers (`queryParamName` is skipped because `http.BaseRequest.url` is immutable after construction)
- Inspector UI: `QA Tools` entry in the `⋮` menu with a date/time picker bottom sheet, amber dot indicator on the menu item, and an active-simulation banner with one-tap clear

**Performance**
- Truncated `BodyViewer` display at 8,000 characters to prevent UI freezes on large responses (the copy button still copies the full body)
- Skipped JSON syntax highlighting for bodies over 10,000 characters and avoided full `jsonDecode` checks on rebuilds
- Deferred response tab formatting in `TapakDetailScreen` to a post-frame callback with `AutomaticKeepAliveClientMixin` to keep tab switching smooth

**API & Dependencies**
- Replaced `ThemeMode` with `TapakThemeMode` for `TapakStore.inspectorThemeMode` to decouple `TapakStore` from `package:flutter/material.dart`
- Updated dependency constraints in `pubspec.yaml` to `dio: ^5.11.1` and `http: ^1.6.0`
- Added pub.dev `topics` (`network`, `logging`, `inspector`, `interceptor`, `http`) to `pubspec.yaml`

**Documentation**
- Added `tapak-agent.md` guide covering HTTP logging, `TapakLog`, QA date simulation, replay, HAR export, and runtime controls
- Expanded `README.md` with QA Date Simulation & Request Replay sections, compatibility/feature tables, and screenshots

## 0.1.0

Initial release.

**HTTP Inspector**
- `TapakInterceptor` — Dio interceptor that records every request/response
- `TapakHttpClient` — `http` package client wrapper with the same recording behaviour
- `TapakInspectorScreen` — searchable transaction list with live request count
- `TapakDetailScreen` — Overview / Request / Response / Error tabs
- Syntax-highlighted JSON body viewer (regex tokenizer, no lag on large responses)
- `List<int>` byte-array response bodies decoded automatically as UTF-8
- Status badge shows a loading spinner while request is in-flight

**Overlay Button**
- `TapakOverlay` — iOS AssistiveTouch-style draggable floating button
- Idle fade, spring press animation, and coloured glow shadow
- Default position: right edge, vertically centred
- `TapakStore.instance.showButton` — show/hide at runtime
- `TapakStore.instance.buttonColor` — custom colour at runtime

**HAR Export**
- `HarExporter.toHarString` / `toHarMap` — HAR 1.2 format
- Export all requests from the inspector, or a single request from the detail screen
- Copies to clipboard

**Request Replay**
- `TapakReplayer.replay()` — re-sends any recorded request via the `http` package
- Replayed transactions flagged with a `↺ replay` badge in the list and detail screen
- Long-press a transaction card to replay via a bottom sheet

**Custom Logger**
- `TapakLog.debug` / `.info` / `.success` / `.warning` / `.danger`
- Entries stored in `TapakStore` and viewable in `TapakLogsScreen`
- Level filter, clear, and dark/light/system theme toggle in the inspector menu
- Console output: double-line box format emitted as a single call to prevent
  interleaving with other log sources

**Inspector UI**
- Search bar toggled via icon (hidden by default)
- `⋮` more menu: theme toggle, View logs, Export HAR, Clear logs
- Dark / Light / System theme toggle that applies to the entire inspector
- Detail screen `⋮` menu: Replay request, Export as HAR

**Performance**
- `formattedRequestBody` / `formattedResponseBody` cached after first access
- Transaction and log lists cached and invalidated only on mutation
- `add()` / `update()` / `addLog()` notifications batched via `Future.microtask`
- Body viewer renders large JSON responses as a single `RichText` widget

**Console Logging**
- `TapakPrinter` formats HTTP requests and responses in a double-line box
- `TapakLog` uses the same box format for visual consistency
- Output capped at 100 lines per body to avoid blocking the isolate
- ANSI colours applied when stdout is a real terminal; plain box in IDE consoles

**Stability**
- All `TapakLog` entry points wrapped in `try/catch` — never crashes the host app
- `TapakInterceptor` guards tapak code; `handler.next()` is always called
- `TapakHttpClient` guards bookkeeping; real network errors still propagate
