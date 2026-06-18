import Foundation
import Combine

final class AyahRepository: ObservableObject {
    @Published private(set) var ayahs: [Ayah] = []
    @Published var currentIndex: Int {
        didSet { UserDefaults.standard.set(currentIndex, forKey: Self.currentIndexKey) }
    }

    private static let currentIndexKey = "nia.currentAyahIndex"

    init() {
        currentIndex = UserDefaults.standard.integer(forKey: Self.currentIndexKey)
        loadAyahs()
        clampCurrentIndex()
    }

    var currentAyah: Ayah? {
        guard ayahs.indices.contains(currentIndex) else { return ayahs.first }
        return ayahs[currentIndex]
    }

    var completedCount: Int {
        min(currentIndex, ayahs.count)
    }

    var progressFraction: Double {
        guard !ayahs.isEmpty else { return 0 }
        return Double(completedCount) / Double(ayahs.count)
    }

    func beginNewSession() {
        currentIndex = 0
    }

    func moveToNextAyah() {
        guard !ayahs.isEmpty else { return }
        currentIndex = min(currentIndex + 1, ayahs.count - 1)
    }

    func ayah(withId id: String) -> Ayah? {
        ayahs.first { $0.id == id }
    }

    private func loadAyahs() {
        guard let url = Bundle.main.url(forResource: "ayahs", withExtension: "json") else {
            ayahs = []
            return
        }

        do {
            let data = try Data(contentsOf: url)
            ayahs = try JSONDecoder().decode([Ayah].self, from: data)
        } catch {
            assertionFailure("Unable to load local ayah JSON: \(error)")
            ayahs = []
        }
    }

    private func clampCurrentIndex() {
        guard !ayahs.isEmpty else {
            currentIndex = 0
            return
        }
        currentIndex = min(max(currentIndex, 0), ayahs.count - 1)
    }
}
