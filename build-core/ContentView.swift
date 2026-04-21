import SwiftUI

struct ContentView: View {
    @EnvironmentObject var store: SharedDataStore
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tag(0)
            VoiceNotesView()
                .tag(1)
            SafetyView()
                .tag(2)
            SettingsView()
                .tag(3)
        }
        .tabViewStyle(.verticalPage)
    }
}
