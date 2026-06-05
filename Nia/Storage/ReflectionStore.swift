import Foundation
import Combine

final class ReflectionStore: ObservableObject {
    @Published private(set) var reflections: [ReflectionEntry] = []

    private let storageURL: URL
    private let calendar: Calendar

    init(
        storageURL: URL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("nia-reflections.json"),
        calendar: Calendar = .current
    ) {
        self.storageURL = storageURL
        self.calendar = calendar
        load()
    }

    var completedAyahIds: Set<String> {
        Set(reflections.map(\.ayahId))
    }

    var dailyStreak: Int {
        let savedDays = Set(reflections.map { calendar.startOfDay(for: $0.createdAt) })
        guard !savedDays.isEmpty else { return 0 }

        var streak = 0
        var day = calendar.startOfDay(for: Date())
        while savedDays.contains(day) {
            streak += 1
            guard let previousDay = calendar.date(byAdding: .day, value: -1, to: day) else { break }
            day = previousDay
        }
        return streak
    }

    func reflections(for ayahId: String) -> [ReflectionEntry] {
        reflections
            .filter { $0.ayahId == ayahId }
            .sorted { $0.createdAt > $1.createdAt }
    }

    func saveReflection(text: String, duaText: String, prompt: String, ayah: Ayah) {
        let trimmedText = text.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedDua = duaText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedText.isEmpty || !trimmedDua.isEmpty else { return }

        let entry = ReflectionEntry(
            id: UUID(),
            ayahId: ayah.id,
            surahName: ayah.surahName,
            surahNumber: ayah.surahNumber,
            ayahNumber: ayah.ayahNumber,
            prompt: prompt,
            text: trimmedText,
            duaText: trimmedDua.isEmpty ? nil : trimmedDua,
            createdAt: Date()
        )
        reflections.insert(entry, at: 0)
        persist()
    }

    private func load() {
        guard FileManager.default.fileExists(atPath: storageURL.path) else {
            reflections = []
            return
        }

        do {
            let data = try Data(contentsOf: storageURL)
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            reflections = try decoder.decode([ReflectionEntry].self, from: data)
        } catch {
            reflections = []
        }
    }

    private func persist() {
        do {
            let encoder = JSONEncoder()
            encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
            encoder.dateEncodingStrategy = .iso8601
            let data = try encoder.encode(reflections)
            try data.write(to: storageURL, options: .atomic)
        } catch {
            assertionFailure("Unable to save reflections locally: \(error)")
        }
    }
}
