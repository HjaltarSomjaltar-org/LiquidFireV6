import SwiftUI

struct LiquidFireSettings: View {
    @AppStorage("fireAnimations") private var animationEnabled = LiquidFireConfiguration.animationsEnabled
    @AppStorage("fireReflections") private var reflectionsEnabled = LiquidFireConfiguration.reflectionsEnabled
    @AppStorage("fireIntensity") private var intensity = LiquidFireConfiguration.intensity
    @AppStorage("fireSpeed") private var speed = LiquidFireConfiguration.speed
    @AppStorage("ambientFireIntensity") private var ambientIntensity = LiquidFireConfiguration.ambientIntensity

    var body: some View {
        NavigationStack {
            ZStack {
                LiquidFireBackground()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 6) {
                        Text("Settings")
                            .font(.system(size: 32, weight: .bold))
                            .shadow(color: .black, radius: 5)
                            .shadow(color: .black.opacity(0.9), radius: 10)
                            .frame(maxWidth: .infinity,
                                   alignment: .leading)

                        sectionTitle("APPEARANCE")

                        settingsRow("Liquid Fire", "flame.fill")
                        settingsRow("Theme", "paintpalette.fill")
                        settingsRow("Display", "iphone")
                        settingsRow("Typography", "textformat")

                        sectionTitle("FEATURE SETTINGS")

                        LiquidFireCard(cornerRadius: 8) {
                            Toggle("Animations",
                                   isOn: $animationEnabled)
                                .tint(.orange)
                        }

                        LiquidFireCard(cornerRadius: 8) {
                            Toggle("Reflections",
                                   isOn: $reflectionsEnabled)
                                .tint(.orange)
                        }

                        LiquidFireCard(cornerRadius: 8) {
                            VStack(alignment: .leading,
                                   spacing: 7) {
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
                            VStack(alignment: .leading, spacing: 7) {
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

                        LiquidFireCard(cornerRadius: 8) {
                            VStack(alignment: .leading, spacing: 7) {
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

                        LiquidFireCard(cornerRadius: 8) {
                            Button {
                                intensity = LiquidFireConfiguration.intensity
                                ambientIntensity = LiquidFireConfiguration.ambientIntensity
                                speed = LiquidFireConfiguration.speed
                                animationEnabled = LiquidFireConfiguration.animationsEnabled
                                reflectionsEnabled = LiquidFireConfiguration.reflectionsEnabled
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
                    .padding(7)
                }
            }
            .foregroundStyle(.white)
            .toolbar(.hidden, for: .navigationBar)
        }
        .preferredColorScheme(.dark)
    }

    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .font(.system(size: 14, weight: .bold))
            .foregroundStyle(.white)
            .shadow(color: .black, radius: 4)
            .shadow(color: .black.opacity(0.9), radius: 8)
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

                LiquidFireCard(cornerRadius: 8) {
                    Text(title)
                        .font(.title2)
                        .shadow(color: .black, radius: 5)
                        .shadow(color: .black.opacity(0.9), radius: 10)
                }
                .padding(20)
            }
            .navigationTitle(title)
        } label: {
            LiquidFireCard(cornerRadius: 8) {
                HStack(spacing: 12) {
                    Image(systemName: icon)
                        .foregroundStyle(.orange)
                        .frame(width: 26)

                    Text(title)

                    Spacer()

                    Image(systemName: "chevron.right")
                        .foregroundStyle(.white.opacity(0.65))
                }
            }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    LiquidFireSettings()
}
