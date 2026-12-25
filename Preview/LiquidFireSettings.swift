import SwiftUI

struct LiquidFireSettings: View {
    @AppStorage("fireAnimations") private var animationEnabled = true
    @AppStorage("fireReflections") private var reflectionsEnabled = true
    @AppStorage("fireIntensity") private var intensity = 0.65
    @AppStorage("fireSpeed") private var speed = 0.40
    @AppStorage("ambientFireIntensity") private var ambientIntensity = 0.85

    var body: some View {
        NavigationStack {
            ZStack {
                LiquidFireBackground()

                ScrollView {
                    VStack(spacing: 8) {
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

                        LiquidFireCard(cornerRadius: 8) {
                            VStack(alignment: .leading, spacing: 10) {
                                HStack {
                                    Text("Ambient Fire Intensity")
                                    Spacer()
                                    Text("\(Int(ambientIntensity * 100))%")
                                        .foregroundStyle(.orange)
                                }
                                Slider(value: $ambientIntensity)
                                    .tint(.orange)
                            }
                        }

                        LiquidFireCard(cornerRadius: 12) {
                            VStack(alignment: .leading, spacing: 10) {
                                HStack {
                                    Text("Animation speed")
                                    Spacer()
                                    Text("\(Int(speed * 100))%")
                                        .foregroundStyle(.orange)
                                }
                                Slider(value: $speed)
                                    .tint(.orange)
                                    .disabled(!animationEnabled)
                            }
                        }

                        LiquidFireCard(cornerRadius: 12) {
                            Button {
                                intensity = 0.65
                                ambientIntensity = 0.85
                                speed = 0.40
                                animationEnabled = true
                                reflectionsEnabled = true
                            } label: {
                                Label("Reset to defaults", systemImage: "arrow.counterclockwise")
                                    .foregroundStyle(.orange)
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(.plain)
                        }

                        sectionTitle("INFORMATION")

                        settingsRow("About", "info.circle")
                        settingsRow("Preview", "eye")
                    }
                    .padding(8)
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
            .padding(.top, 8)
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
