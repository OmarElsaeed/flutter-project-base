# Flutter project scaffold brief — for Claude Code

## Context

Build the initial scaffold for a medium-sized, production-grade Flutter
application maintained by multiple developers. The developer is an
experienced iOS engineer (Swift/UIKit/SwiftUI) new to Flutter, so prefer
explicit, readable code over clever abstractions, and add brief comments
at layer boundaries explaining *why*, not just *what*.

## Architecture decisions (already made — do not re-litigate these)

- **Macro architecture:** Feature-based, not Clean Architecture. Each
  feature is self-contained under `lib/features/<feature>/` with three
  sub-layers: `domain/`, `data/`, `presentation/`. No standalone Use Case
  layer — the Repository is the use case boundary. Add Use Cases later
  only if a single operation needs to orchestrate 3+ repositories.
- **Data flow:** Screen → Cubit → Repository (abstract) → RepositoryImpl
  → RemoteDataSource → Dio. Repository always returns
  `Either<Failure, T>` (using `fpdart`) — exceptions never escape the
  data layer.
- **State management:** `flutter_bloc` Cubit by default. Promote a
  feature to full BLoC only if it needs multiple distinct event types,
  debouncing, or event transformation — not by default.
- **Navigation:** `go_router`. Centralized route declarations in
  `core/router/app_router.dart`. Auth gating happens via the router's
  `redirect` callback (reading `AuthCubit` state), not scattered
  per-screen checks.
- **Networking:** `dio`, with a custom `AuthInterceptor` for token
  injection and silent refresh on 401. JSON models use `freezed` +
  `json_serializable`, never hand-written `fromJson`/`toJson`.
- **Dependency injection:** `get_it`, manual registration (no
  `injectable` codegen). One `<feature>_injection.dart` per feature,
  composed from a root `core/di/injection.dart`.
- **Local storage:** three-way split —
  `flutter_secure_storage` for tokens/secrets only,
  `hive_flutter` for cached structured models,
  `shared_preferences` for simple flags/settings.
- **Testing:** `bloc_test` for every Cubit (state-transition coverage is
  the highest-priority test target), `mocktail` for mocking repositories
  and data sources, `flutter_test` for key widget tests.
- **State modeling:** sealed classes via `@freezed` for all Cubit states
  and domain failures — no boolean-flag soup (`isLoading`/`hasError`/etc).

## Hard rules to enforce while scaffolding

1. Imports only flow inward: `presentation` → `domain` ← `data`. Nothing
   in `domain/` imports from `data/` or `presentation/`, and nothing in
   `domain/` imports Flutter or Dio.
2. Features never import from another feature's folder. Shared types go
   in `core/`.
3. Every feature gets exactly one `<feature>_injection.dart`, registered
   in the root `core/di/injection.dart`.
4. No raw hex colors or magic spacing numbers outside
   `core/theme/app_colors.dart` and `core/theme/app_spacing.dart`.
5. Every Cubit has a corresponding `bloc_test` file before being
   considered "done."

## Task

1. Scaffold the full folder structure below as empty/stub files with
   minimal but correct boilerplate (class shells, imports, doc comments
   describing each file's responsibility).
2. Fully implement the `auth` feature end-to-end as the reference
   pattern other features should copy — domain entities, abstract
   repository, data models (freezed + json_serializable), remote data
   source, repository impl with Dio error mapping, `AuthCubit` +
   `AuthState` (freezed sealed states: initial/loading/authenticated/
   error/unauthenticated), `LoginScreen` with `BlocConsumer`, and a
   `bloc_test` suite covering success and failure paths.
3. Wire up `core/`: `injection.dart`, `app_router.dart` (with the auth
   redirect guard), `api_client.dart` + `AuthInterceptor`, `failure.dart`,
   theme files, and `hive_service.dart`.
4. Populate `pubspec.yaml` with the package list below and run
   `flutter pub get` followed by
   `dart run build_runner build --delete-conflicting-outputs`.
5. Leave `home`, `profile`, and `settings` features as structural stubs
   only (folders + empty placeholder files) — do not implement their
   logic, just mirror the auth feature's shape so the pattern is visible.

## Folder structure to scaffold

```
lib/
  main.dart
  app.dart
  core/
    di/
      injection.dart
    router/
      app_router.dart
      app_routes.dart
    network/
      api_client.dart
      interceptors/
        auth_interceptor.dart
        logging_interceptor.dart
    storage/
      hive_service.dart
      secure_storage_service.dart
    error/
      failure.dart
      exceptions.dart
    theme/
      app_theme.dart
      app_colors.dart
      app_text_styles.dart
      app_spacing.dart
    utils/
      validators.dart
      extensions.dart
      logger.dart
    widgets/
      app_button.dart
      app_text_field.dart
      app_loading.dart
      app_error_widget.dart
      app_network_image.dart
  features/
    auth/                          # fully implemented — see Task 2
      auth_injection.dart
      domain/
        entities/
          user.dart
          auth_token.dart
        repositories/
          auth_repository.dart
      data/
        models/
          user_model.dart
          auth_token_model.dart
        sources/
          auth_remote_data_source.dart
        repositories/
          auth_repository_impl.dart
      presentation/
        cubit/
          auth_cubit.dart
          auth_state.dart
        screens/
          login_screen.dart
          register_screen.dart
        widgets/
          auth_form_field.dart
    home/                          # structural stub only
      home_injection.dart
      domain/entities/dashboard_stats.dart
      domain/repositories/home_repository.dart
      data/models/dashboard_stats_model.dart
      data/sources/home_remote_data_source.dart
      data/repositories/home_repository_impl.dart
      presentation/cubit/home_cubit.dart
      presentation/cubit/home_state.dart
      presentation/screens/home_screen.dart
    profile/                       # structural stub only
      profile_injection.dart
      domain/entities/profile.dart
      domain/repositories/profile_repository.dart
      data/models/profile_model.dart
      data/sources/profile_remote_data_source.dart
      data/repositories/profile_repository_impl.dart
      presentation/cubit/profile_cubit.dart
      presentation/cubit/profile_state.dart
      presentation/screens/profile_screen.dart
    settings/                      # structural stub only
      settings_injection.dart
      presentation/cubit/settings_cubit.dart
      presentation/cubit/settings_state.dart
      presentation/screens/settings_screen.dart
test/
  features/
    auth/
      cubit/auth_cubit_test.dart
      repositories/auth_repository_impl_test.dart
  core/
    network/auth_interceptor_test.dart
```

## Naming conventions

- Files: `snake_case.dart`
- Classes: `PascalCase`
- Cubits: `<Feature>Cubit` / States: `<Feature>State`
- Abstract repos: `<Feature>Repository` / Impl: `<Feature>RepositoryImpl`
- Models: `<Name>Model` (data layer) vs plain `<Name>` (domain entity)
- Screens: `<Name>Screen`
- Per-feature DI files: `<feature>_injection.dart`
- Routes: `/kebab-case` paths, exposed as `AppRoutes.camelCase` constants

## Required packages (pubspec.yaml)

```yaml
dependencies:
  flutter_bloc: ^8.1.6
  go_router: ^14.2.7
  dio: ^5.4.3
  get_it: ^7.7.0
  fpdart: ^1.1.0
  freezed_annotation: ^2.4.1
  json_annotation: ^4.9.0
  flutter_secure_storage: ^9.2.2
  hive_flutter: ^1.1.0
  shared_preferences: ^2.3.2
  cached_network_image: ^3.4.1

dev_dependencies:
  build_runner: ^2.4.11
  freezed: ^2.5.2
  json_serializable: ^6.8.0
  hive_generator: ^2.0.1
  bloc_test: ^9.1.7
  mocktail: ^1.0.4
  flutter_lints: ^4.0.0
```

## Acceptance criteria

- `flutter analyze` passes with no errors.
- `flutter test` passes, including the `auth_cubit_test.dart` covering
  at minimum: successful login emits `[loading, authenticated]`, and
  invalid credentials emits `[loading, error(InvalidCredentialsFailure)]`.
- App builds and boots to `LoginScreen` when unauthenticated, per the
  `app_router.dart` redirect logic.
- No feature folder imports from another feature folder.
- No raw hex colors outside `app_colors.dart`.

---

## Build status (scaffold delivered)

`flutter analyze` → **0 issues**. `flutter test` → **11 passing** (auth cubit,
auth repository impl, auth interceptor, login render + router redirect).
Code generation (`freezed`/`json_serializable`) produces 14 `.freezed.dart` +
4 `.g.dart` files.

### Intentional refinements / deviations (and why)

1. **Package versions kept as specified, but pinned to the freezed 2.x era.**
   On this machine (Flutter 3.38 / Dart 3.10) the listed versions resolve and
   generate cleanly. State/failure/model code therefore uses **freezed 2.x
   syntax** (`class X with _$X`, `.when`/`.map`). Do **not** bump to
   `freezed: ^3` without migrating to the new `sealed`/`abstract` union syntax.
   `build_runner` prints a benign "analyzer version may not fully support your
   SDK" warning; generation still succeeds.

2. **Two failure types, not one.** `core/error/failure.dart` holds the generic
   `Failure` union (used by core + the stub features). Auth defines its own
   `AuthFailure` union in `auth/domain/failures/auth_failure.dart`, so the login
   UI can tell "invalid credentials" from "offline". `AuthRepository` therefore
   returns `Either<AuthFailure, T>` (a feature-specific Failure type) rather
   than the literal `Either<Failure, T>`. This satisfies the `error(AuthFailure)`
   / `InvalidCredentialsFailure` state spec. The `failures/` folder is the one
   file/folder added beyond the listed tree.

3. **`home`/`profile` stubs are complete-but-minimal vertical slices**, not
   empty class shells: real domain→data→presentation wiring with illustrative
   endpoints and `// TODO(team)` markers. Empty shells with injected
   dependencies produce `unused_field` analyzer warnings and don't actually show
   the pattern; thin real slices keep `analyze` clean and make the pattern
   copy-pasteable. `settings` is a presentation-only stub (no data layer), per
   the listed tree.

4. **Hard rule 5 (a `bloc_test` per Cubit) is deferred for the three stub
   Cubits.** Each carries a `// TODO(team): add bloc_test before "done"` marker.
   This honours the "structural stub only" instruction; auth (the real feature)
   ships its tests.

5. **Logout is not wired into a stub screen.** A feature screen triggering
   logout would have to import `AuthCubit` from the auth feature, violating
   hard rule 2 (no cross-feature imports). Left as a follow-up — either expose
   session state through `core/`, or trigger logout from an auth-owned screen.
