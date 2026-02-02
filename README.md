# imposter_who

Flutter party game where players try to identify the liar.

## Overview

Imposter Who is a social party game that supports classic pass-and-play and an
online room mode. Players pick categories, set the number of players and liars,
and optionally enable a time limit, hints, or troll mode for extra chaos.

## Features

- Classic mode with device pass-around flow
- Online rooms with join codes and live updates
- Category-based word lists in English and Turkish
- Configurable players, imposter count, time limit, and hints
- Localized UI with `en` and `tr` support

## Tech Stack

- Flutter and Dart
- Riverpod state management
- GoRouter navigation
- Convex backend for online rooms
- SharedPreferences for local device state

## Project Structure

- `lib/` Flutter app code
- `lib/features/` screens and presentation logic
- `assets/words/` category word lists
- `convex/` backend functions and schema

## Setup

Prerequisites:

- Flutter SDK
- Dart SDK (included with Flutter)
- Node.js for Convex tooling

Install dependencies:

- `flutter pub get`
- `npm install`

## Run

- `flutter run`

Common targets:

- `flutter run -d chrome`
- `flutter run -d ios`
- `flutter run -d android`

## Tests

- `flutter test`

## Backend (Convex)

Online mode uses Convex. The deployment URL is configured in
`lib/core/config/convex_config.dart`.

To connect your own Convex project:

- Create a Convex project and get a deployment URL
- Update `AppConvexConfig.deploymentUrl` and `AppConvexConfig.clientId`
- Run `npx convex dev` from the repository root

## Localization

App strings live under `lib/l10n/` and word lists under `assets/words/`.
