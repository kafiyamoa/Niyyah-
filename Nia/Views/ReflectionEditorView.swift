import SwiftUI

struct ReflectionEditorView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var reflectionStore: ReflectionStore
    let ayah: Ayah

    @State private var selectedPromptIndex = 0
    @State private var reflectionText = ""
    @State private var duaText = ""

    private var selectedPrompt: String {
        ayah.reflectionPrompts.indices.contains(selectedPromptIndex)
            ? ayah.reflectionPrompts[selectedPromptIndex]
            : "What is this ayah inviting me to notice today?"
    }

    var body: some View {
        NavigationStack {
            ZStack {
                SoftBackground()

                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        Text(ayah.reference)
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(NiaTheme.rose)

                        NiaCard {
                            VStack(alignment: .leading, spacing: 14) {
                                Text("Guided prompt")
                                    .font(.headline)
                                    .foregroundStyle(NiaTheme.cocoa)

                                Picker("Prompt", selection: $selectedPromptIndex) {
                                    ForEach(ayah.reflectionPrompts.indices, id: \.self) { index in
                                        Text("Prompt \(index + 1)").tag(index)
                                    }
                                }
                                .pickerStyle(.segmented)

                                Text(selectedPrompt)
                                    .font(.title3.weight(.medium))
                                    .foregroundStyle(NiaTheme.rose)
                                    .lineSpacing(5)
                            }
                        }

                        TextEditor(text: $reflectionText)
                            .frame(minHeight: 180)
                            .scrollContentBackground(.hidden)
                            .padding(16)
                            .background(NiaTheme.card)
                            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                            .overlay(alignment: .topLeading) {
                                if reflectionText.isEmpty {
                                    Text("Write freely, softly, and honestly…")
                                        .foregroundStyle(NiaTheme.cocoa.opacity(0.35))
                                        .padding(.horizontal, 22)
                                        .padding(.vertical, 24)
                                }
                            }

                        VStack(alignment: .leading, spacing: 10) {
                            Text("Personal dua")
                                .font(.headline)
                                .foregroundStyle(NiaTheme.cocoa)
                            TextEditor(text: $duaText)
                                .frame(minHeight: 120)
                                .scrollContentBackground(.hidden)
                                .padding(16)
                                .background(NiaTheme.card)
                                .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                                .overlay(alignment: .topLeading) {
                                    if duaText.isEmpty {
                                        Text("Turn your reflection into a dua…")
                                            .foregroundStyle(NiaTheme.cocoa.opacity(0.35))
                                            .padding(.horizontal, 22)
                                            .padding(.vertical, 24)
                                    }
                                }
                        }

                        PrimaryButton(title: "Save Reflection") {
                            reflectionStore.saveReflection(text: reflectionText, duaText: duaText, prompt: selectedPrompt, ayah: ayah)
                            dismiss()
                        }
                    }
                    .padding(24)
                }
            }
            .navigationTitle("Reflect")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .foregroundStyle(NiaTheme.rose)
                }
            }
        }
    }
}
