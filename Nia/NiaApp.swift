import SwiftUI

@main
struct NiaApp: App {
    @StateObject private var ayahRepository = AyahRepository()
    @StateObject private var reflectionStore = ReflectionStore()

    var body: some Scene {
        WindowGroup {
            RootTabView()
                .environmentObject(ayahRepository)
                .environmentObject(reflectionStore)
        }
    }
}
