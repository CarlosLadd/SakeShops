# Local Sake Shops (iOS)

A small SwiftUI app that lists local sake shops in Nagano and shows a detail
screen for each one. Built as a take-home challenge with an emphasis on
**modular, clean architecture**, testability, and reusability.

| | |
|---|---|
| **Platform** | iOS 17.6+ |
| **UI** | SwiftUI (no UIKit, except a bridged `SFSafariViewController` for the in-app browser) |
| **Language** | Swift 5.10 |
| **Dependencies** | None (Foundation, SwiftUI, Swift Testing only) |
| **Tooling** | Xcode 16+ |

---

<img width="500" height="1087" alt="Simulator Screenshot - iPhone 17 Pro - 2026-06-16 at 14 55 49" src="https://github.com/user-attachments/assets/0e6efb73-c2a4-43f6-b989-8869e5db34c4" />
<img width="500" height="1087" alt="Simulator Screenshot - iPhone 17 Pro - 2026-06-16 at 14 55 55" src="https://github.com/user-attachments/assets/d0f1330e-a820-46b4-8df1-c4ed15417904" />


## Features

- **List screen** — every shop with its name, address, and a star rating, sorted by rating (highest first).
- **Detail screen** — hero image, name, description, star rating, plus:
  - a **tappable address** that opens the location in Maps (uses the supplied maps link, falling back to an Apple Maps query built from coordinates);
  - a **"Visit Website" button** that opens the site in an in-app Safari tab.
- Graceful handling of **missing data** (e.g. shops with no picture) and **user-facing error states** with a retry action.

---

## Architecture

The app follows **MVVM inside a Clean, modular architecture**. All the logic
lives in a single local Swift package, `SakeKit`, split into five modules whose
boundaries are enforced by the compiler (each is a separate SPM target). The app
target itself is a thin **composition root**.

```
┌───────────────────────────────────────────────┐
│ SakeShops (app target) — composition root only │
└───────────────────────────────────────────────┘
                      │ wires
   ┌──────────────────┼─────────────────────┐
   ▼                  ▼                      ▼
SakeShopsFeature   SakeData            (injects use case)
   │  │               │  │
   │  └──▶ SakeDesignSystem            └──▶ SakeNetworking
   ▼                  ▼
SakeDomain ◀──────────┘   (SakeData implements SakeDomain's protocols)
```

| Module | Responsibility | Depends on |
|---|---|---|
| **SakeDomain** | Pure business models (`SakeShop`), repository **protocol**, and the `FetchSakeShopsUseCase`. Knows nothing about JSON, networking, or SwiftUI. | — |
| **SakeNetworking** | Generic, reusable networking: `Endpoint`, `HTTPClient`, `URLSessionHTTPClient`, `APIClient`/`NetworkService`, and a typed `NetworkError`. No app-specific knowledge. | — |
| **SakeData** | DTOs, DTO→domain mapping, `RemoteSakeShopRepository`, and the bundled JSON. Implements the domain's repository protocol. | Domain, Networking |
| **SakeDesignSystem** | Reusable UI primitives: `StarRatingView`, `RemoteImageView`, `ErrorStateView`, `SafariView`, design tokens. Domain-agnostic. | — |
| **SakeShopsFeature** | The List and Detail screens with their MVVM view models and value-based navigation. | Domain, DesignSystem |

### Why these choices

- **Dependency inversion** — the domain owns the `SakeShopRepository` protocol; the data layer implements it. Use cases and view models depend only on abstractions, so the data source can change without touching them.
- **Reusable for a different API** — `RemoteSakeShopRepository` talks to a generic `NetworkService`. The challenge ships local JSON, so `BundleHTTPClient` serves the bundled file behind the exact same `HTTPClient` protocol as `URLSessionHTTPClient`. **Pointing the app at a live API is a one-line change** inside `SakeShopDataSourceFactory` (swap the client + base URL); nothing else changes.
- **DI without a framework** — dependencies are injected through initializers and assembled once in `AppComposition`. This is the most testable, least magical form of DI and keeps the modules free of any container library.
- **One type per file, no magic numbers** — spacing/sizing live in `DesignTokens`; resource names and the stand-in URL live in one `Constants` enum.
- **State as data** — each view model exposes an explicit state enum (`loading` / `loaded` / `failed`), so views are a pure function of state and errors always surface to the user.
- **Scoped ATS exception** — one shop's image is served over `http` (`ts1.mm.bing.net`). Rather than disabling App Transport Security globally, the app's `Info.plist` adds a narrow `NSExceptionDomains` entry for `mm.bing.net` (with subdomains) only; all other traffic still requires `https`. Blocked or missing images degrade gracefully to a placeholder regardless.

---

## Project structure

```
SakeShops/
├── SakeShops.xcodeproj
├── SakeShops/                  # App target (composition root)
│   ├── SakeShopsApp.swift
│   └── AppComposition.swift
├── SakeKit/                    # Local Swift package — all the logic
│   ├── Package.swift
│   ├── Sources/
│   │   ├── SakeDomain/
│   │   ├── SakeNetworking/
│   │   ├── SakeData/           # includes Resources/sake_shops.json
│   │   ├── SakeDesignSystem/
│   │   └── SakeShopsFeature/
│   └── Tests/                  # one test target per module; mocks in dedicated Mocks/ folders
└── README.md
```

---

## Setup

No third-party dependencies — nothing to install.

1. Open `SakeShops.xcodeproj` in Xcode 16 or later.
2. The local `SakeKit` package is referenced by the project. If Xcode hasn't
   resolved it, run **File ▸ Packages ▸ Resolve Package Versions**.
3. Select an iOS Simulator (e.g. iPhone 15) and press **⌘R** to run.

> **Linking note:** `SakeKit` is added to the project as a *local* package and
> its products (`SakeData`, `SakeDomain`, `SakeShopsFeature`) are linked to the
> app target. If you re-create the project, add the package via
> **File ▸ Add Package Dependencies… ▸ Add Local…**, select the `SakeKit`
> folder, and link those three products to the `SakeShops` target.

---

## Testing

Run **⌘U** in Xcode, or from the command line:

```bash
cd SakeKit
xcodebuild test -scheme SakeKit-Package \
  -destination 'platform=iOS Simulator,name=iPhone 15'
```

There are **21 unit tests** across four package test targets covering the
networking client, DTO mapping, the repository (including an integration test
against the real bundled JSON), the use case, and both view models. **Mocks live
in dedicated `Mocks/` files**, separate from the tests that use them.

The app target adds an end-to-end **composition smoke test** (bundled JSON →
repository → use case → view model) and a **UI flow test** that launches the app,
taps a shop, and verifies the detail screen appears.

---

## Use of AI

This project was developed with **Claude Code** (Anthropic's CLI, Claude Opus).
How it was used:

- **Architecture & scaffolding** — I directed the overall modular/Clean design and the module boundaries; the AI generated the package manifest, the module sources, and the boilerplate (DTOs, mappers, view models) against that design.
- **Tests & mocks** — the AI drafted the test suites and the dedicated mock files, which I reviewed for meaningful coverage of the state transitions and error paths.
- **Iteration** — the AI ran the test suite via `xcodebuild` and fixed issues until all tests passed.

All architectural decisions, trade-offs, and the requirements interpretation
were human-led; the AI accelerated implementation and kept the code consistent.

---

## What I'd do next

If I were to maintain this for the long term, in rough priority order:

1. **Localization** — move all user-facing strings (titles, error messages, button labels) into a `Localizable.strings` catalog; the app currently hardcodes English copy.
2. **Offline caching / persistence** — add a caching layer (e.g. SwiftData or a disk cache) behind the repository so shops are available offline and image loading is cached.
3. **Snapshot tests** — add snapshot tests for the design-system components (`StarRatingView`, `RemoteImageView`, `SakeShopRowView`) to lock down their appearance; a list→detail UI flow test is already in place.
4. **Map preview** — embed a small `Map` (MapKit) on the detail screen rather than only deep-linking out.
5. **Pull-to-refresh & pagination** — once backed by a real API, support refreshing and paged loading in the list.
6. **Accessibility & Dynamic Type passes** — audit VoiceOver labels and large text layouts.
7. **CI** — wire up `xcodebuild test` in CI to run the suite on every push.
