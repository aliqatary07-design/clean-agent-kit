---
name: flutter-clean-architecture
description: Universal Flutter/Dart clean-architecture rules - follow existing pubspec state management, separate UI/state/data layers, keep build() under 80 lines with extracted widget classes, const constructors, and builder lists. Use whenever working in a Flutter/Dart project.
---

# Flutter Clean Architecture

## Project Conventions First
- Inspect `pubspec.yaml` before writing code to identify the existing state management, routing, networking, and codegen packages.
- Strictly follow the project's established architecture and packages; never introduce a second state-management pattern or unrequested dependency.

## Layer Separation
1. **UI Layer**: Widgets only — render state and forward user events. No API calls, JSON parsing, or business logic.
2. **State Layer**: Holds screen/app state, invokes data layer, maps results/errors into UI state.
3. **Data / Domain Layer**: Repositories, services, typed immutable models (`fromJson`/`toJson`), and pure Dart business logic (unit-testable without Flutter bindings or `BuildContext`).

## Widget & Dart Discipline
- Keep every `build()` method under 80 lines; extract subtrees into private `StatelessWidget` classes, never `_buildFoo()` helper methods.
- Use `const` constructors, `const EdgeInsets`/`SizedBox`, and explicit `ListView.builder` / `GridView.builder` / sliver builders for dynamic lists.
- Order imports cleanly (`dart:`, then `package:`, then relative); use braces `{}` on all control flow.
- Dispose controllers, focus nodes, and subscriptions in `dispose()`, and guard `BuildContext` after `await` with `if (!mounted) return;` or `if (!context.mounted) return;`.

## Verification
- Run `flutter analyze` and `flutter test` after edits; refactor any layer violation or >80-line `build()` before finishing.
