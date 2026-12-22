# Conventions

## Dart

- **Dart 3.14+**: dot shorthands (`.center`, `.new()`, `.broadcast()`), primary constructors where they fit, records, patterns, sealed types, class modifiers.
- **Imports**: always `package:` imports, never relative. Import a folder's **barrel**, not its files. Order: `dart:`, then packages, sorted.
- **Barrels**: every folder with several files has a barrel named after the folder (`services/services.dart`), and each package has one at `lib/<package>.dart`.
- **Null safety**: never use `!`. Use patterns (`if (x case final value?)`) or promotion with an early return.
- **No `else`, no ternary**: guard clauses and early returns keep the main path flat; use a `switch` expression instead of `? :`.
- **Braces on every `if`**, even a one-line `return`.
- **Function bodies in steps**: guard clauses, then preparing values, then the work, then the result, separated by one blank line. Lines that belong together stay together.
- **Descriptive names**, including pattern variables (`stagedCount`, not `s`).
- **Comments**: the code explains itself. Comment only the non-obvious *why*. Public API gets `///` docs that say more than the name. No TODOs for obvious work.
- **Async**: wrap intentionally unawaited futures in `unawaited(...)`. Dispose every controller, subscription and timer.
- **Logging**: `printLog`, `printDebug`, `printWarning`, `printError` from `core`. Never `print`, never log user content or secrets.
- **Small files**: one class or widget per file, split by responsibility.

## Flutter

- **Design system**: build with `package:sofluffy_ui` (`Button`, `Tappable`, `ImageView`, dialogs, `FluffyTheme`). Missing a component? Add it to `packages/sofluffy_ui` (the submodule) rather than writing a one-off.
- **Tokens**: `Spacing.dX` for every dimension (padding, gaps, radii, icon sizes) and theme colours only. No magic numbers, no hardcoded colours.
- **Strings**: every user-facing string through `context.l10n` (`packages/l10n`). Never hardcode English in widgets.
- **State**: `ChangeNotifier` view models with Provider. Business logic lives in view models and services, not widgets.
- **UI types**: `ui/frames/` (smart, read view models with `context.select`, never `context.watch`), `ui/pages/`, `ui/widgets/` (dumb), `ui/dialogs/`. Use `ChangeNotifierProvider.value` + `context.select` instead of `ListenableBuilder`.
- **Imports**: `flutter/widgets.dart`; `material.dart` only where a Material widget is truly needed.
- **Buttons**: one `.primary` per screen or card for the real next step; other actions `.ghost`. Avoid `.secondary` (a heavy black pill in light mode).
- **Text sizes**: body text `body2` (17) or `base1`/`base2`; never `body1` (24 pt, bigger than titles).
- **Rows ending in actions**: exactly one `Expanded`, holding all the text that may shrink.

## Features

- A feature module has `lib/<feature>.dart` (barrel), `lib/feature/` (the engine `Feature`), `lib/services/`, `lib/models/`, `lib/view_models/`, `lib/ui/`.
- Its messages live in `proto/ferret/<feature>/v1/`, package `ferret.<feature>.v1`. Never reuse or renumber a field; reserve removed ones.
- Settings keys are snake_case under the feature id (`clipboard.sync_images`); enum values are stored by name.
- Platform code goes in a `packages/ferret_<capability>` plugin package with a Dart interface, so other apps can reuse it.
- Features never import each other. Share through `engine`, `feature_kit` or a capability package.
- **Beta**: a feature that works in tests but hasn't met enough real devices gets a `BetaTag` (feature_kit) beside its switch, prompt or bar, and "(beta)" in tooltips and menus through `BetaFeature.label`, never on a button's own label. Once it has, take it out of `BetaFeature._inBeta`: every tag for it goes away.

## Docs

- Write to one reader, in plain words: the problem, then how Ferret solves it and how to use it. Short sentences. No marketing words (seamless, revolutionary, game-changer, supercharge, unlock, effortless, blazing).
- Links between pages are relative `.md` links so they work on GitHub too.

## Changelog

`CHANGELOG.md` is what people read before they update: the GitHub release notes and Ferret's own update notes are cut from it.

- **Shape of a release**: `## [Unreleased]` (renamed to `## [0.7.0] - 2026-12-30` when it ships), an optional one-sentence summary, then `### Added`, `### Changed` and `### Fixed`, in that order, leaving out the empty ones.
- **Grouped by area**: under each type, `#### <emoji> <Area>`, such as `#### 🖥️ Ferret Desktop`, `#### 🪞 Screen`, `#### 📋 Clipboard`, `#### 📦 Files`. An area appears once per type: add to the group that's there, never a second group or a stray entry outside it.
- **One entry per feature**: before adding a line, read the section. A new part of something this release already lists goes into that entry; three entries about one thing become one.
- **An entry**: `- **Name**: what it does for you. [How](docs/features/page.md#heading)`. One or two short sentences: the feature and the main point, not every key and setting, which belong in its docs page. No emoji on an entry; its group's heading has one.
- **Never list a fix to something that hasn't been released yet**: change its entry instead.
- **Plain Markdown only**: headings, bullets, bold, `code` and links, which is all Ferret's update notes show. No `## ` heading inside a release (the release script ends the section there), and docs links stay relative (`docs/…md`), which the script points at the website.

## Git

- **Gitmoji** messages, short and imperative: `✨ Add clipboard sync`, `🐛 Fix reconnect after sleep`, `📝 Add pairing docs`, `♻️ Split session router`, `✅ Add discovery tests`, `🔧 Update buf config`.
- One logical change per commit; keep unrelated edits out.
