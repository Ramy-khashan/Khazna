# خزنة (Khazna)

Private personal-finance app: spending, savings goals, statistics, receipts.
Flutter **3.44.8** (via fvm) + Supabase.

## Setup

1. Create a Supabase project.
2. Apply the schema (tables, RLS, storage bucket and policies):
   ```bash
   supabase link --project-ref <your-ref>
   supabase db push
   ```
   Or paste every file in `supabase/migrations/` into the SQL editor, oldest first.
3. Copy `env.example.json` to `env.json` and fill in the project URL and the
   **publishable** key (Dashboard → Project Settings → API Keys).
   `env.json` is git-ignored. **Never** put the `service_role` / secret key in the app.
4. Run:
   ```bash
   fvm flutter pub get
   fvm flutter run --dart-define-from-file=env.json
   ```

## Release (Google Play)

1. Create the upload keystore once (keep it and its passwords safe; losing it
   means asking Play support for an upload-key reset):
   ```bash
   keytool -genkey -v -keystore android/app/upload-keystore.jks \
     -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```
2. Copy `android/key.properties.example` to `android/key.properties` and fill in
   the passwords. Both files are git-ignored. Without it, release builds are
   signed with the debug key and Play rejects them.
3. Bump `version:` in `pubspec.yaml` (the `+N` build number must grow every upload).
4. Build:
   ```bash
   fvm flutter build appbundle --release --dart-define-from-file=env.json \
     --obfuscate --split-debug-info=build/debug-info
   ```
   Upload `build/app/outputs/bundle/release/app-release.aab`, and keep
   `build/debug-info/` for that version to symbolicate crash stack traces.
5. To share an APK outside Play, build one per CPU instead of the ~60MB
   universal APK (`app-arm64-v8a-release.apk` fits almost every phone):
   ```bash
   fvm flutter build apk --release --split-per-abi --dart-define-from-file=env.json \
     --obfuscate --split-debug-info=build/debug-info
   ```

## Force update

Each build has a plain number per platform in `lib/core/constants/secrets.dart`
(`androidVersion`, `iosVersion`). On launch and every time the app returns to the
foreground it looks up its row in the `app_versions` table; if that row has
`enabled = false`, the app shows a blocking "Update required" screen with a store link.

- Apply `supabase/migrations/20261023000000_app_versions.sql` once.
- With every store release: bump the number in `secrets.dart`, then add its row:
  ```sql
  insert into app_versions (platform, version, note) values ('android', 2, 'v1.1.0');
  ```
- Block / unblock a build (Table Editor works too):
  ```sql
  update app_versions set enabled = false where platform = 'android' and version = 1;
  update app_versions set enabled = true  where platform = 'android' and version = 1;
  -- block every Android build older than 5
  update app_versions set enabled = false where platform = 'android' and version < 5;
  ```
- A build with **no row**, or a failed request (offline), is never blocked, so
  users are not locked out by a network error or a forgotten insert.
- Set the real App Store id in `AppConstants.iosStoreUrl` before shipping iOS.

## Project structure

Same layout as our other apps: BLoC + get_it (`sl`) + go_router + easy_localization.

```
lib/
  main.dart / khazna_app.dart
  config/
    app_controller/   AppControllerBloc: auth status, theme, hide amounts, app lock
    router/           go_router; redirects on auth status, ShellRoute holds the
                      per-user data blocs + the app lock
    theme/
  core/
    components/       shared widgets (AmountText, AppButton, RequestView, …)
    constants/        AppStrings (translation keys), colors, enums, storage keys
    funcations/       service_locator, translation (.trans), router_handler, …
    repository/       one repository per table + DataSync (tells blocs to reload
                      after a write) + models
  modules/
    auth/<feature>/   controller/ (bloc + part event/state)  view/ (screen + widget/)
    common/           navbar, app_lock
    pages/            dashboard, expenses, expense_form, savings, goal_details,
                      stats, settings, categories, receipt
assets/languages/     ar.json, en.json
```

## Recommended Supabase dashboard settings

- Auth → URL Configuration: add `com.ramykhashan.khazna://login-callback` to **Redirect URLs**
  (confirmation emails deep-link back into the app; otherwise they go to `localhost:3000`).
- Auth → Email: keep **Confirm email** ON; set minimum password length ≥ 10.
- Auth → enable **Leaked password protection**.
- Auth → Sessions: consider a shorter inactivity timeout.
- Run **Database → Advisors → Security** and make sure it is clean.

## Security model

| Layer | What protects your data |
|---|---|
| Database | RLS on every table (`user_id = auth.uid()`), anon role revoked, triggers block linking to another user's goal/category |
| Receipts | Private bucket, per-user folder enforced by storage policies, 10 MB limit, image/PDF MIME whitelist, type detected from file bytes, 60-second signed URLs |
| Session | Tokens in Keychain / Android Keystore (not SharedPreferences), PKCE flow |
| Device | Biometric / passcode lock on open and after 30 s in background; turning lock off requires auth |
| Screen | Android `FLAG_SECURE` (no screenshots / recents preview); privacy cover on iOS app switcher; "hide amounts" mode |
| Backups | `allowBackup=false` + data extraction rules; Keychain items `ThisDeviceOnly` |
| Salary | Optional and off by default; turning it off deletes the number from the server |
| Errors | Raw server errors are never shown in the UI |
# Khazna
