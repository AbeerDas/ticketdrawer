import SwiftData
import SwiftUI

@main
struct TicketDrawerApp: App {
    let container: ModelContainer

    init() {
        // UI tests start each run from the sample nights alone, kept in memory so a run never touches the nights saved on the simulator.
        let isUITest = ProcessInfo.processInfo.arguments.contains("-ui-testing")
        do {
            container = try ModelContainer(
                for: Night.self, ScrapbookSticker.self, configurations: ModelConfiguration(isStoredInMemoryOnly: isUITest)
            )
        } catch {
            fatalError("TicketDrawer couldn't open its saved nights: \(error)")
        }
        SampleData.seedIfEmpty(container.mainContext)
    }

    var body: some Scene {
        WindowGroup {
            RootView()
        }
        .modelContainer(container)
    }
}

/// The three tabs. Logging opens as a sheet over whichever tab is showing, so it never loses your place.
struct RootView: View {
    @State private var selectedTab = Tab.drawer
    @State private var isLogging = false
    @State private var newStickerID: UUID?
    @AppStorage(Appearance.storageKey) private var appearance = Appearance.system

    enum Tab { case drawer, log, profile }

    var body: some View {
        TabView(selection: $selectedTab) {
            DrawerView()
                .tabItem { Label("Drawer", systemImage: "tray.full") }
                .tag(Tab.drawer)
            Color.clear
                .tabItem { Label("Log", systemImage: "plus.circle.fill") }
                .tag(Tab.log)
            ProfileView(selectedStickerID: $newStickerID)
                .tabItem { Label("Profile", systemImage: "person.crop.circle") }
                .tag(Tab.profile)
        }
        .onChange(of: selectedTab) { previous, current in
            if current == .log {
                selectedTab = previous
                isLogging = true
            }
        }
        .tint(Color("AccentColor"))
        .preferredColorScheme(appearance.colorScheme)
        .sheet(isPresented: $isLogging) {
            LogFlowView { stickerID in
                isLogging = false
                if let stickerID {
                    newStickerID = stickerID
                    selectedTab = .profile
                }
            }
        }
    }
}
