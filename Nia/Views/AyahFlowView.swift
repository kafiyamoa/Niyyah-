import SwiftUI

struct AyahFlowView: View {
    @EnvironmentObject private var ayahRepository: AyahRepository
    @EnvironmentObject private var reflectionStore: ReflectionStore
    @State private var showTafsir = false
    @State private var showJournal = false

    var body: some View {
        ZStack {
            SoftBackground()

            if let ayah = ayahRepository.currentAyah {
                ScrollView {
                    VStack(spacing: 22) {
                        Text(ayah.reference)
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(NiaTheme.rose)

                        NiaCard {
                            VStack(spacing: 26) {
                                Text(ayah.arabicText)
                                    .font(.system(size: 34, weight: .regular, design: .serif))
                                    .multilineTextAlignment(.center)
                                    .lineSpacing(12)
                                    .foregroundStyle(NiaTheme.cocoa)
                                    .environment(\.layoutDirection, .rightToLeft)

                                Divider().opacity(0.35)

                                Text(ayah.translation)
                                    .font(.title3)
                                    .multilineTextAlignment(.center)
                                    .lineSpacing(6)
                                    .foregroundStyle(NiaTheme.cocoa.opacity(0.82))
                            }
                        }

                        VStack(spacing: 12) {
                            PrimaryButton(title: "Understand") {
                                withAnimation(.easeInOut) { showTafsir.toggle() }
                            }

                            SecondaryButton(title: "Reflect") {
                                showJournal = true
                            }
                        }

                        if showTafsir {
                            NiaCard {
                                VStack(alignment: .leading, spacing: 12) {
                                    Label("Tafsir summary", systemImage: "leaf")
                                        .font(.headline)
                                        .foregroundStyle(NiaTheme.rose)

                                    Text(ayah.tafsirSummary)
                                        .font(.body)
                                        .lineSpacing(5)
                                        .foregroundStyle(NiaTheme.cocoa.opacity(0.82))

                                    Text("Source: \(ayah.tafsirSource)")
                                        .font(.caption)
                                        .foregroundStyle(NiaTheme.cocoa.opacity(0.58))
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            .transition(.opacity.combined(with: .move(edge: .top)))
                        }

                        Button {
                            ayahRepository.moveToNextAyah()
                            showTafsir = false
                        } label: {
                            Label("Move to next ayah", systemImage: "arrow.right")
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(NiaTheme.rose)
                        }
                        .padding(.top, 8)
                    }
                    .padding(24)
                }
                .sheet(isPresented: $showJournal) {
                    ReflectionEditorView(ayah: ayah)
                        .environmentObject(reflectionStore)
                }
            } else {
                ContentUnavailableView("No ayahs found", systemImage: "book", description: Text("Add local ayah JSON data to begin."))
            }
        }
        .navigationTitle("Reflection")
        .navigationBarTitleDisplayMode(.inline)
    }
}
