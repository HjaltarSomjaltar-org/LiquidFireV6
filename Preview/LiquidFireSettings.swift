import SwiftUI

struct LiquidFireSettings: View {
    @State private var animationEnabled = true
    @State private var reflectionsEnabled = true
    @State private var intensity = 0.65

    var body: some View {
        NavigationStack {
            ZStack {
                LiquidFireBackground()

                ScrollView {
                    VStack(spacing: 12) {
                        Text("Settings")
                            .font(.system(size: 30, weight: .bold))
                            .frame(maxWidth: .infinity,
                                   alignment: .leading)

                        sectionTitle("APPEARANCE")

                        settingsRow("Liquid Fire", "flame.fill")
                        settingsRow("Theme", "paintpalette.fill")
                        settingsRow("Display", "iphone")
                        settingsRow("Typography", "textformat")

                        sectionTitle("FEATURE SETTINGS")

                        LiquidFireCard(cornerRadius: 12) {
                            Toggle("Animations",
                                   isOn: $animationEnabled)
                                .tint(.orange)
                        }

                        LiquidFireCard(cornerRadius: 12) {
                            Toggle("Reflections",
                                   isOn: $reflectionsEnabled)
                                .tint(.orange)
                        }

                        LiquidFireCard(cornerRadius: 12) {
                            VStack(alignment: .leading,
                                   spacing: 10) {
                                HStack {
                                    Text("Fire intensity")
                                    Spacer()
                                    Text("\(Int(intensity * 100))%")
                                        .foregroundStyle(.orange)
                                }

                                Slider(value: $intensity)
                                    .tint(.orange)
                            }
                        }

                        sectionTitle("INFORMATION")

                        settingsRow("About", "info.circle")
                        settingsRow("Preview", "eye")
                    }
                    .padding(16)
                }
            }
            .foregroundStyle(.white)
            .toolbar(.hidden, for: .navigationBar)
        }
        .preferredColorScheme(.dark)
    }

    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .font(.system(size: 12, weight: .semibold))
            .foregroundStyle(.orange)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.top, 12)
    }

    private func settingsRow(
        _ title: String,
        _ icon: String
    ) -> some View {
        NavigationLink {
            ZStack {
                LiquidFireBackground()

                LiquidFireCard(cornerRadius: 14) {
                    Text(title)
                        .font(.title2)
                }
                .padding(20)
            }
            .navigationTitle(title)
        } label: {
            LiquidFireCard(cornerRadius: 12) {
                HStack(spacing: 12) {
                    Image(systemName: icon)
                        .foregroundStyle(.orange)
                        .frame(width: 26)

                    Text(title)

                    Spacer()

                    Image(systemName: "chevron.right")
                        .foregroundStyle(.gray)
                }
            }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    LiquidFireSettings()
}
