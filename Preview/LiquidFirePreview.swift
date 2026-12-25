import SwiftUI

struct LiquidFirePreview: View {
    @AppStorage("fireIntensity") private var intensity = LiquidFireConfiguration.intensity
    @AppStorage("fireSpeed") private var speed = LiquidFireConfiguration.speed
    @AppStorage("fireAnimations") private var animationEnabled = LiquidFireConfiguration.animationsEnabled

    var body: some View {
        GeometryReader { geometry in
            let availableHeight = geometry.size.height
            let mainHeight = max(110, availableHeight * 0.19)
            let textureHeight = max(155, availableHeight - 475)
        ScrollView(showsIndicators: false) {
            VStack(spacing: 7) {
                HStack(spacing: 8) {
                    Image(systemName: "flame.fill")
                        .font(.system(size: 27))
                        .foregroundStyle(.orange)

                    Text("Liquid Fire")
                        .font(.system(size: 27, weight: .bold))
                        .foregroundStyle(.white)

                    Spacer()

                    Image(systemName: "bell")
                        .font(.system(size: 21))
                        .foregroundStyle(.white)
                }
                .padding(.horizontal, 6)
                .shadow(color: .black.opacity(0.95), radius: 5)
                .shadow(color: .black.opacity(0.85), radius: 10)

                Text("VOLCANIC INTERFACE V15")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.9))
                    .shadow(color: .black, radius: 4)
                    .shadow(color: .black.opacity(0.9), radius: 8)

                HStack(spacing: 7) {
                    metric("Surface", "ACTIVE")
                    metric("Engine", "METAL")
                }

                LiquidFireCard(cornerRadius: 8) {
                    VStack(spacing: 3) {
                        Text("VOLCANIC SURFACE")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(.white.opacity(0.8))

                        Text("Liquid Metal")
                            .font(.system(size: 42, weight: .bold))
                            .foregroundStyle(.orange)

                        Text("Dynamic texture")
                            .font(.system(size: 14))
                            .foregroundStyle(.white.opacity(0.85))

                        LiquidFireTexture()
                            .frame(height: 24)
                    }
                    .frame(minHeight: mainHeight)
                }

                HStack(spacing: 7) {
                    metric("Intensity", "\(Int(intensity * 100))%")
                    metric("Motion", "\(Int(speed * 100))%")
                }

                LiquidFireCard(cornerRadius: 8) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("SURFACE ACTIVITY")
                            .font(.system(size: 12, weight: .semibold))

                        LiquidFireTexture()
                            .frame(height: textureHeight)
                    }
                }

                LiquidFireCard(cornerRadius: 6) {
                    HStack(spacing: 8) {
                        Circle()
                            .fill(Color.orange)
                            .frame(width: 8, height: 8)

                        Text(animationEnabled
                             ? "Dynamic surface active"
                             : "Static surface")

                        Spacer()

                        Image(systemName: "flame.fill")
                            .foregroundStyle(.orange)
                    }
                    .font(.system(size: 13, weight: .medium))
                }
            }
            .padding(.horizontal, 7)
            .padding(.vertical, 4)
        }
        }
        .preferredColorScheme(.dark)
    }

    private func metric(_ label: String, _ value: String) -> some View {
        LiquidFireCard(cornerRadius: 8) {
            VStack(spacing: 3) {
                Text(label)
                    .font(.system(size: 12))
                    .foregroundStyle(.white.opacity(0.8))

                Text(value)
                    .font(.system(size: 23, weight: .bold))
            }
            .frame(minHeight: 48)
        }
    }
}
