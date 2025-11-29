## Repo snapshot

- Project: Flutter e-commerce app (Flutter 3 / Dart SDK ^3.9)
- Entry points: `lib/main.dart` -> `lib/app.dart` (uses `GetMaterialApp`)
- Feature layout: `lib/features/*` (authentication, cart, checkout, dashboard, products, etc.)
- Utilities: `lib/utils/` contains `http`, `local_storage`, `theme`, and constants.

## High-level architecture (why/how)

- The app is organized by feature under `lib/features/`. Each feature contains UI, controllers, and internal widgets.
- State & navigation use GetX (`get` package). Controllers extend `GetxController` and are retrieved with `Get.find()` or the `.to` shortcut (e.g. `OnboardingController.to`).
- Local persistence uses `GetStorage` via wrapper in `lib/utils/local_storage/storage_utlity.dart`.
- Networking uses a small helper `THttpHelper` (`lib/utils/http/http_client.dart`) built on `package:http` and a base URL constant in `lib/utils/constants/api_constants.dart`.
- Firebase and Supabase are present in `pubspec.yaml` — expect cloud services (auth, firestore, storage, messaging) to be integrated in feature controllers.

## Key files to consult when making changes

- App bootstrap: `lib/main.dart`, `lib/app.dart` (look for `GetMaterialApp` configuration and theming)
- Onboarding flow: `lib/features/authentication/screens/onboarding/` and `lib/features/authentication/controller/onboarding_controller.dart`
- HTTP: `lib/utils/http/http_client.dart` and `lib/utils/constants/api_constants.dart` (update base URL here)
- Local storage: `lib/utils/local_storage/storage_utlity.dart` (GetStorage initialization)
- Theming: `lib/utils/theme/theme.dart` (app-wide light/dark themes)

## Project-specific conventions & patterns

- Feature-first layout: add new features under `lib/features/<feature>/` with subfolders for `screens`, `controller`, `widgets`.
- Controllers are GetX controllers; provide a static getter `static XController get to => Get.find();` when useful — many controllers in this repo follow that pattern.
- Use `THttpHelper` for simple network calls to keep networking consistent. Update `api_constants.dart` rather than scattering base URLs.
- Use `GetStorage.init()` with a bucket name before using storage; the helper wraps initialization.

## Build / run / test (developer workflows)

- Install dependencies: `flutter pub get`
- Run (mobile): `flutter run` (or `flutter run -d <device>`). For iOS simulators, run `pod install` under `ios/` if CocoaPods change.
- Build release: `flutter build apk` / `flutter build ios`
- Tests: `flutter test` (this repo currently contains widget test scaffold in `test/widget_test.dart`).
- Linting and analysis: this repo uses `flutter_lints` and `analysis_options.yaml` at the root.

## Integration points & environment notes

- Firebase packages are included — ensure `google-services.json` (Android) and `GoogleService-Info.plist` (iOS) are configured when running against real Firebase projects.
- Supabase is present (`supabase_flutter`) — check environment-specific initialization in startup code if you switch to Supabase backend.
- The app uses many assets under `assets/images/` and `assets/icons/` — keep `pubspec.yaml` updated if you add assets.

## Examples (small, concrete)

- Find onboarding controller: `lib/features/authentication/controller/onboarding_controller.dart` and use: `final c = OnboardingController.to;` or `Get.put(OnboardingController());`
- Make an HTTP GET: use `THttpHelper.get('endpoint')` (see `lib/utils/http/http_client.dart`) and parse the returned map per helper's response format.
- Read/write storage: use the storage utility wrapper in `lib/utils/local_storage/storage_utlity.dart` instead of using `GetStorage` directly.

## What to avoid / watch for

- Don't hardcode API base URLs in feature files — update `lib/utils/constants/api_constants.dart` or the helper.
- When adding dependencies that need native setup (Firebase, image_picker, etc.), update both `android/` and `ios/` platform files and run `flutter pub get` + `pod install`.

If anything here looks off or you want more detail in a particular area (e.g., CI, release signing, or Firebase init steps), tell me which area and I'll expand the instructions.
