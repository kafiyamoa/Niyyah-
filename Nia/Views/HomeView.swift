import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var ayahRepository: AyahRepository
    @EnvironmentObject private var reflectionStore: ReflectionStore

    var body: some View {
        NavigationStack {
            ZStack {
                SoftBackground()

                VStack(spacing: 26) {
                    Spacer()

                    VStack(spacing: 10) {
                        Text("Nia")
                            .font(.system(size: 54, weight: .semibold, design: .serif))
                            .foregroundStyle(NiaTheme.rose)

                        Text("Begin with intention. Reflect one ayah at a time.")
                            .font(.subheadline)
                            .multilineTextAlignment(.center)
                            .foregroundStyle(NiaTheme.cocoa.opacity(0.72))
                    }

                    NiaCard {
                        VStack(spacing: 18) {
                            Text("Today’s gentle pace")
                                .font(.headline)
                                .foregroundStyle(NiaTheme.cocoa)

                            SwiftUI.ProgressView(value: ayahRepository.progressFraction)
                                .tint(NiaTheme.rose)

                            Text("\(reflectionStore.completedAyahIds.count) reflected • \(reflectionStore.dailyStreak) day streak")
                                .font(.footnote)
                                .foregroundStyle(NiaTheme.cocoa.opacity(0.65))

                            if let ayah = ayahRepository.currentAyah {
                                Text("Continue with \(ayah.reference)")
                                    .font(.subheadline.weight(.medium))
                                    .foregroundStyle(NiaTheme.cocoa)
                            }
                        }
                    }

                    VStack(spacing: 12) {
                        NavigationLink {
                            AyahFlowView()
                        } label: {
                            Text("Continue Current Ayah")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .foregroundStyle(.white)
                                .background(NiaTheme.rose)
                                .clipShape(Capsule())
                        }
                        .buttonStyle(.plain)

                        Button("Begin New Reflection Session") {
                            ayahRepository.beginNewSession()
                        }
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(NiaTheme.rose)
                    }

                    Spacer()
                }
                .padding(28)
            }
            .navigationBarHidden(true)
        }
    }
}
