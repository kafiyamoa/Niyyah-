import SwiftUI

struct JournalView: View {
    @EnvironmentObject private var reflectionStore: ReflectionStore

    var body: some View {
        NavigationStack {
            ZStack {
                SoftBackground()

                if reflectionStore.reflections.isEmpty {
                    ContentUnavailableView(
                        "Your journal is waiting",
                        systemImage: "book.pages",
                        description: Text("Saved reflections will appear here by surah and ayah.")
                    )
                    .foregroundStyle(NiaTheme.cocoa)
                } else {
                    List {
                        ForEach(reflectionStore.reflections) { entry in
                            VStack(alignment: .leading, spacing: 8) {
                                Text(entry.reference)
                                    .font(.headline)
                                    .foregroundStyle(NiaTheme.rose)

                                Text(entry.prompt)
                                    .font(.subheadline.weight(.medium))
                                    .foregroundStyle(NiaTheme.cocoa.opacity(0.72))

                                if !entry.text.isEmpty {
                                    Text(entry.text)
                                        .font(.body)
                                        .foregroundStyle(NiaTheme.cocoa)
                                        .lineLimit(4)
                                }

                                if let dua = entry.duaText, !dua.isEmpty {
                                    Text("Dua: \(dua)")
                                        .font(.callout.italic())
                                        .foregroundStyle(NiaTheme.rose.opacity(0.85))
                                        .lineLimit(3)
                                }

                                Text(entry.createdAt, style: .date)
                                    .font(.caption)
                                    .foregroundStyle(NiaTheme.cocoa.opacity(0.5))
                            }
                            .padding(.vertical, 10)
                            .listRowBackground(NiaTheme.card)
                        }
                    }
                    .scrollContentBackground(.hidden)
                }
            }
            .navigationTitle("Journal")
        }
    }
}
