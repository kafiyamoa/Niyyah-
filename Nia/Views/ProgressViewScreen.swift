import SwiftUI

struct ProgressViewScreen: View {
    @EnvironmentObject private var ayahRepository: AyahRepository
    @EnvironmentObject private var reflectionStore: ReflectionStore

    var body: some View {
        NavigationStack {
            ZStack {
                SoftBackground()

                VStack(spacing: 18) {
                    NiaCard {
                        VStack(spacing: 12) {
                            Text("Daily streak")
                                .font(.headline)
                                .foregroundStyle(NiaTheme.cocoa)
                            Text("\(reflectionStore.dailyStreak)")
                                .font(.system(size: 64, weight: .semibold, design: .rounded))
                                .foregroundStyle(NiaTheme.rose)
                            Text("days of saved reflection")
                                .font(.footnote)
                                .foregroundStyle(NiaTheme.cocoa.opacity(0.62))
                        }
                        .frame(maxWidth: .infinity)
                    }

                    NiaCard {
                        VStack(alignment: .leading, spacing: 14) {
                            Text("Completed ayahs")
                                .font(.headline)
                                .foregroundStyle(NiaTheme.cocoa)

                            SwiftUI.ProgressView(
                                value: Double(reflectionStore.completedAyahIds.count),
                                total: Double(max(ayahRepository.ayahs.count, 1))
                            )
                            .tint(NiaTheme.rose)

                            Text("\(reflectionStore.completedAyahIds.count) of \(ayahRepository.ayahs.count) ayahs reflected")
                                .font(.subheadline)
                                .foregroundStyle(NiaTheme.cocoa.opacity(0.65))
                        }
                    }

                    Spacer()
                }
                .padding(24)
            }
            .navigationTitle("Progress")
        }
    }
}
