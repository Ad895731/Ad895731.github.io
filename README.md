# Aditya Pandey — Developer Portfolio (Flutter Web)

Live site: **https://ad895731.github.io/**

Dark minimal engineer portfolio built with **Flutter Web** (`Material 3`), using layered architecture (`domain` / `data` / `ui`) and responsive layouts for desktop, tablet, and mobile viewports.

## Edit Content

All profile details, links, projects, experience, skills, and education live in a single file: [`lib/data/repositories/portfolio_repository.dart`](lib/data/repositories/portfolio_repository.dart).

## Run Locally

```bash
flutter run -d chrome
```

## Verify & Build for Web

```bash
flutter analyze --fatal-infos
flutter test
flutter build web --release --base-href="/"
```

## Automatic Deployment

Every push to `main` triggers [`.github/workflows/deploy-web.yml`](.github/workflows/deploy-web.yml), which analyzes, tests, builds, and publishes to **https://ad895731.github.io/** via GitHub Pages.
