import Foundation

struct Ayah: Identifiable, Codable, Equatable {
    let id: String
    let surahName: String
    let surahNumber: Int
    let ayahNumber: Int
    let arabicText: String
    let translation: String
    let tafsirSummary: String
    let tafsirSource: String
    let reflectionPrompts: [String]

    var reference: String {
        "\(surahName) \(surahNumber):\(ayahNumber)"
    }
}

struct ReflectionEntry: Identifiable, Codable, Equatable {
    let id: UUID
    let ayahId: String
    let surahName: String
    let surahNumber: Int
    let ayahNumber: Int
    let prompt: String
    var text: String
    var duaText: String?
    let createdAt: Date

    var reference: String {
        "\(surahName) \(surahNumber):\(ayahNumber)"
    }
}
