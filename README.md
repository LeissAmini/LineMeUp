# LineMeUp

An iOS app for checking Premier League lineups before kickoff. It lists upcoming matches, shows each team's predicted or confirmed starting XI on a pitch, and lets you save favorite teams so their matches show up first.

Built for CPSC 411 (Mobile Device Application Programming for iOS), Fall 2026, at CSU Fullerton.

## Team

- Leiss Amini

## Features

| Screen | What it does |
|---|---|
| **Matches** | Upcoming Premier League matches grouped by day, with team logos, kickoff time and lineup status. Pull down to refresh. |
| **Match Detail** | Opens from a match. Switch between home and away, see the formation and starting XI on a pitch (or as a list), and the substitutes. Tap the star under a team to save it. |
| **Players** | Every player in the loaded lineups, with a search bar for player or team name. Tap a player to open their match. |
| **Favorites** | Your saved teams and their next kickoff. Swipe to remove one, or clear them all. |
| **Settings** | How many days of matches to show, favorites first on/off, pitch or list layout, and show/hide substitutes. |

- Lineup status badge: **Not announced**, **Predicted**, or **Confirmed**.
- Kickoff times are shown in your own timezone.
- Loading, error and empty states on every screen that loads data, with a **Try again** button when a request fails.
- Animations: the favorite star springs when tapped, and switching between home and away animates.
- Works in Light and Dark Mode (system colors only).

## External API

[PitchAPI](https://pitchapi.dev) (`https://api.pitchapi.dev/v1`), authenticated with an `X-API-KEY` header.

| Endpoint | Used for |
|---|---|
| `GET /leagues/{leagueId}/matches?status=upcoming` | Match list (teams, logos, kickoff time, score) |
| `GET /matches/{matchId}/lineups` | Formation, confirmed flag, starters with pitch positions, substitutes |

Responses are decoded with `Codable` (`convertFromSnakeCase`, ISO 8601 dates). A rejected key (401) and too many requests (429) each get their own message.

## Persistence

- **Favorite teams** are saved as JSON in `UserDefaults` every time you add or remove one (`LineupStore.swift`).
- **Settings** are saved with `@AppStorage`.

Both are still there after closing and reopening the app.

## Swift data types used

| Type | Where | Why |
|---|---|---|
| Struct | `Match`, `Team`, `Player`, `Lineup` | Value types decoded from the API |
| Class | `LineupStore` | One shared `ObservableObject` the screens watch |
| Enum | `LineupStatus`, `LoadState`, `APIError` | Fixed sets of states and errors |
| Array | `matches`, `favoriteTeams` | Ordered lists shown in the UI |
| Dictionary | `lineups`, `lineupErrors` | Look up a match's lineup or error by match id |
| Set | `favoriteIDs` | Quick "is this team a favorite?" check |
| Tuple | `matchesByDay` | Pairs a day with its matches for list sections |
| Optional | `scoreHome`, `starters`, `shirtNumber` | Values the API may leave out |

## Setup

1. Clone the repo and open `LineMeUp.xcodeproj` in Xcode.
2. Get an API key from [PitchAPI](https://pitchapi.dev).
3. Copy the example config and paste your key in:
   ```bash
   cp Config/Secrets.example.xcconfig Config/Secrets.xcconfig
   ```
   ```
   PITCHAPI_KEY = your_key_here
   ```
   `Secrets.xcconfig` is in `.gitignore`, so the key never goes to GitHub.
4. Pick an iPhone simulator (iOS 17 or later) and press **Run**.

## Screenshots

| Matches | Match Detail | Players | Favorites | Settings |
|---|---|---|---|---|
| ![Matches](Screenshots/matches.png) | ![Match Detail](Screenshots/detail.png) | ![Players](Screenshots/players.png) | ![Favorites](Screenshots/favorites.png) | ![Settings](Screenshots/settings.png) |

## Known limitations

- Premier League only.
- Lineups usually appear about 48 hours before kickoff, so matches further out show "Not announced".
- The Players screen lists starters only, not substitutes.
- Lineups are loaded one match at a time, so the list can take a few seconds to fill in.
- Matches are grouped by the date the API sends, so a late kickoff can appear under the previous or next day depending on your timezone.
- Data is not cached, so the app needs an internet connection.
