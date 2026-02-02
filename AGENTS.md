# AGENTS.md - TopOn Flutter Demo

## Build & Run Commands
- `flutter pub get` - Install dependencies
- `flutter run` - Run the app (debug mode)
- `flutter build apk` - Build Android APK
- `flutter build ios` - Build iOS app
- `flutter test` - Run all tests
- `flutter test test/path_to_test.dart` - Run a single test file

## Architecture
- **lib/main.dart** - App entry point with AdsInitializer setup
- **lib/ads/** - Ads module (TopOn/AnyThink SDK integration)
  - `config/` - Ad placements, slots, scenes configuration
  - `managers/` - Ad type managers (interstitial, rewarded, banner, native, splash)
  - `core/` - Core ads logic
  - `widgets/` - Ad UI widgets
- **lib/screens/** - App screens/pages
- Uses `secmtp_sdk` (TopOn/AnyThink Flutter SDK)

## Code Style
- Dart SDK: >=3.0.0 <4.0.0
- Use relative imports within lib/
- Follow Flutter/Dart naming: `snake_case` files, `PascalCase` classes, `camelCase` methods
- Async init pattern: use `WidgetsBinding.instance.addPostFrameCallback` for SDK init
- Check `mounted` before calling `setState` in async callbacks

## Landing the Plane (Session Completion)

**When ending a work session**, you MUST complete ALL steps below. Work is NOT complete until `git push` succeeds.

**MANDATORY WORKFLOW:**

1. **File issues for remaining work** - Create issues for anything that needs follow-up
2. **Run quality gates** (if code changed) - Tests, linters, builds
3. **Update issue status** - Close finished work, update in-progress items
4. **PUSH TO REMOTE** - This is MANDATORY:
   ```bash
   git pull --rebase
   bd sync
   git push
   git status  # MUST show "up to date with origin"
   ```
5. **Clean up** - Clear stashes, prune remote branches
6. **Verify** - All changes committed AND pushed
7. **Hand off** - Provide context for next session

**CRITICAL RULES:**
- Work is NOT complete until `git push` succeeds
- NEVER stop before pushing - that leaves work stranded locally
- NEVER say "ready to push when you are" - YOU must push
- If push fails, resolve and retry until it succeeds
