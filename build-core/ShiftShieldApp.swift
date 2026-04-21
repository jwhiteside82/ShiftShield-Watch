import SwiftUI

@main
struct ShiftShieldApp: App {
    @StateObject private var store = SharedDataStore.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}
