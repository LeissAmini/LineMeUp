import SwiftUI

@main
struct LineMeUpApp: App {
    // created once and runs the whole time the app is so no data is lost
    @StateObject private var store = LineupStore()

    var body: some Scene {
        WindowGroup {
            TabView {
                MatchesView()
                    .tabItem { Label("Matches", systemImage: "sportscourt") }
                PlayersView()
                    .tabItem { Label("Players", systemImage: "person.3") }
                FavoritesView()
                    .tabItem { Label("Favorites", systemImage: "star") }
                SettingsView()
                    .tabItem { Label("Settings", systemImage: "gearshape") }
            }
            // shares the store with all the screens
            .environmentObject(store)
        }
    }
}
