# CLAUDE.md

Guidance for Claude Code and other agents working in this repository. Follow [CONVENTIONS.md](CONVENTIONS.md) for every change.

## Project

**F.E.R.R.E.T.** (Fast Encrypted Relay for Resuming Every Task) lets you continue what you were doing on another of your devices: web pages, media, clipboard, files, notifications, messages and calls, between Android, iOS, macOS, Linux and Windows. It works on the local network, with no account and **no telemetry**. Licensed GPL-3.0; the protocol spec (`docs/spec`, `proto/`) is MIT.

## Commands

```bash
scripts/get.sh                 # pub get for the whole workspace
scripts/gen.sh                 # proto/ -> packages/protocol (buf lint + generate + barrels)
scripts/check.sh [path]        # format, analyze, test (one package or all)
cd apps/ferret && flutter test test/screens   # renders every main screen to temp/screens (light/dark; phone as Android, iphone as iOS, popover as macOS) for review
scripts/docs.sh serve|check|reference|build   # landing + docs site; reference regenerates the protocol page from proto/

cd apps/ferret && flutter run -d macos     # or an emulator: never the user's own phone
cd apps/ferret_cli && dart run bin/ferret.dart --help
```

Use the latest stable Flutter. The scripts detect [puro](https://puro.dev), then [fvm](https://fvm.app), then the `flutter` on PATH.

## Layout

| Directory | Purpose |
|---|---|
| `apps/ferret/` | The Flutter app for every platform: `main.dart`, wiring, platform folders. Entry point only |
| `apps/ferret_cli/` | `ferret-cli` command line and headless daemon (pure Dart). The app binary is `ferret` |
| `apps/ferret_docs/` | The site, ferret.sofluffy.io (Jaspr): the landing page at `/` (`lib/landing/`) and `docs` read in place under `/docs`, sidebar built from its folders. |
| `modules/<feature>/` | One feature each: its `Feature` (engine side) and its UI. Features never import each other |
| `modules/shell/` | App shell: onboarding, devices, pairing, settings, tier detection; hosts feature UIs |
| `packages/core/` | Injector, logging, settings, secret storage (pure Dart) |
| `packages/protocol/` | Generated from `proto/`. Never edit by hand; run `scripts/gen.sh` |
| `packages/transport/` | Noise XX secure channel, framing, LAN discovery (pure Dart) |
| `packages/lan_discovery/` | mDNS / DNS-SD in pure Dart: DNS codec, responder, browser, local network helpers. Shared by transport, Quick Share and AirPlay |
| `packages/engine/` | Identity, trust store, pairing, sessions, the `Feature` API (pure Dart) |
| `packages/feature_kit/` | What a feature module plugs into the app: `FeatureUi`, shared Ferret widgets |
| `packages/ferret_<capability>/` | Flutter plugin packages with the platform code for one capability (Kotlin, Swift, C++, D-Bus), reusable outside Ferret |
| `packages/sofluffy_ui/` | Design system (git submodule). Edit it here when Ferret needs a new component, then commit and push inside the submodule |
| `packages/sofluffy_texture/` | Shared GPU-texture plugin (git submodule, public repo `SoFluffyOS/sofluffy_texture`): shows decoded video frames as a Flutter texture. Edit it here, then commit and push inside the submodule |
| `proto/` | Protobuf source of truth, linted and checked for breaking changes with `buf` |
| `docs/` | The docs site, and the only copy of each page. `docs/spec/` is the protocol spec |
| `extensions/browser/` | WebExtension (TypeScript) |
| `magisk/`, `lsposed/` | Android root modules |
| `branding/` | Logo sources (SVG): plated icon, dark icon, glyph, one-colour template. `scripts/generate_icons.sh` renders every app icon, the menubar glyph and the docs logo from them |

Dependencies point one way: `apps` → `modules` → `packages`. Packages never import modules or apps.

## Architecture

- **Engine** (`packages/engine`): `FerretEngine` owns the identity, the trust store, discovery, pairing and one `Session` per connected trusted device. Everything a device says arrives as an `Envelope` (`proto/ferret/v1/envelope.proto`) routed by its `feature` id.
- **Features** implement `Feature` (engine side, pure Dart where possible) and `FeatureUi` (Flutter side). Each owns its proto package `proto/ferret/<feature>/v1/` and its settings keys `<feature>.*`. Adding a feature never changes the envelope, the engine or another feature.
- **Capabilities and tiers**: platform abilities sit behind interfaces in each `ferret_<capability>` package. Android has four tiers (standard, Shizuku, root/Magisk, LSPosed); the active tier is detected at runtime and features ask for a capability, never for root.
- **Security**: every connection is Noise XX. A device is trusted only after pairing (QR offer with a one-time secret, or comparing a 6-digit code). Untrusted channels may only pair.

## Rules that matter most here

- **Privacy is the product.** No analytics, crash reporting SDKs, Firebase, Google Play Services or network calls other than to the user's own paired devices (and a self-hosted relay they configured), except the update check (`modules/updates`: GitHub's latest release once a day with `User-Agent: Ferret` and nothing else, off with one switch, see `docs/privacy.md`). Never log message contents, clipboard contents, SMS, notification text, keys or secrets.
- **Device testing**: use emulators and simulators, or a QA build with its own application ID (`io.sofluffy.ferret.qa`). Always pass `--no-uninstall` to `flutter test -d <device>`. Never uninstall, clear or overwrite the user's installed app.
- Generated files (`*.pb*.dart`, `lib/<feature>.dart` barrels in `packages/protocol`) come from `scripts/gen.sh` only.

## Checklist before commit

- `scripts/check.sh <package>` passes: format, no analyzer issues, tests green
- New behaviour has tests; protocol changes pass `buf lint` and `buf breaking`
- The rules in CONVENTIONS.md hold (no `!`, no `else`, no ternary, braces on every `if`, barrels, no redundant comments)
- A user-facing feature has its page in `docs` and its entry in `CHANGELOG.md` under `## [Unreleased]`, in its area's group (see Changelog in CONVENTIONS.md)
- One logical change per commit, Gitmoji message

## Pull requests that touch the UI

Show **Before** and **After** screenshots of every screen and state the change touches; a new screen shows After only.

1. Add the states to its `apps/ferret/test/screens/*_screens_test.dart` (the moment after a tap, not only the first frame).
2. After: run that test on the branch. Before: run it on `main` in a `git worktree` (`git submodule update --init`, then `pub get`), with the same states added there only, never committed.
3. Crop both to the part that changed and put them side by side, labelled Before and After, in `temp/pr-<number>/` (gitignored). Phone light is the minimum; add dark or the computer size where they differ.
4. GitHub's API can't attach images: give the person the folder, and leave a **Screenshots** section in the PR description for them to drag the images into. Never commit screenshots or push them to a branch.
