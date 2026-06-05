import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem { Label("Home", systemImage: "house") }

            JournalView()
                .tabItem { Label("Journal", systemImage: "book.closed") }

            ProgressViewScreen()
                .tabItem { Label("Progress", systemImage: "sparkles") }
        }
        .tint(NiaTheme.rose)
    }
}
