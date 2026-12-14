# Sawyer’s Chess App for iOS

This fork targets https://chess.sawyerlikescode.com. The iOS app, widget and share
extension use `com.sawyerlikescode.chess` and matching app groups. The app's
custom URL scheme is `com.sawyerlikescode.chess`.

## GitHub Actions

Push this source to your fork. Enable Actions, select **Sawyer iOS**, then
**Run workflow**. Download **Sawyer-Chess-iOS-unsigned** from the completed run.
It contains an unsigned IPA that must be signed before installing on an iPhone.
The workflow does not upload to TestFlight or the App Store.

The build uses upstream's Firebase-free entry point (`lib/main_fdroid.dart`)
on iOS too. Push notifications and Crashlytics are disabled until you configure
your own Firebase project and Apple push credentials. Local notifications remain.

If your lila/lila-ws deployment requires a mobile WebSocket signing value, set
the repository Actions secret `SAWYER_WS_SECRET` to the matching value. Otherwise
the upstream development value is used. This is a client-embedded protocol value,
not an admin credential; never put server administration secrets in the app.

## Server compatibility

HTTP API, WebSocket and asset requests use your domain through
`config/sawyer.json`. The website advertises that same WebSocket and asset host.
Opening explorer, tablebase and external engine services retain upstream's public
endpoints; configure their existing `LICHESS_*` defines in this JSON if you host
those services too. Credits, licenses and upstream translations are preserved.

Your server must support the mobile API version used by this checkout. Register
or allow OAuth client `lichess_mobile` with callback
`com.sawyerlikescode.chess://login-callback` on your server. For universal links,
serve an Apple app-site-association file for your Apple team and bundle ID.
Login and live games still need device testing against your deployment.

## Local development / signing

With the Flutter version from pubspec.yaml on macOS:

```sh
flutter pub get
dart run build_runner build
flutter run --target=lib/main_fdroid.dart --dart-define-from-file=config/sawyer.json
```

For TestFlight, register the main app and both extension bundle IDs with your
Apple developer team, enable their matching App Groups and associated domains,
and supply your team's certificates/provisioning profiles to a signed archive
workflow. The unsigned artifact is not a TestFlight build.
