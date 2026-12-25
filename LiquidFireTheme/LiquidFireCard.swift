import SwiftUI

struct LiquidFireCard<Content: View>: View {
    @Environment(\.accessibilityReduceMotion)
    private var reduceMotion
    @AppStorage("fireAnimations") private var animationEnabled = LiquidFireConfiguration.animationsEnabled
    @AppStorage("fireReflections") private var reflectionsEnabled = LiquidFireConfiguration.reflectionsEnabled
    @AppStorage("fireIntensity") private var intensity = LiquidFireConfiguration.intensity
    @AppStorage("fireSpeed") private var speed = LiquidFireConfiguration.speed

    let cornerRadius: CGFloat
    let content: Content

    init(
        cornerRadius: CGFloat = LiquidFireConfiguration.defaultCornerRadius,
        @ViewBuilder content: () -> Content
    ) {
        self.cornerRadius = cornerRadius
        self.content = content()
    }


    var body: some View {
        let shape = LiquidFireOrganicShape(
            radius: min(cornerRadius, LiquidFireConfiguration.maximumCornerRadius)
        )

        content
            .padding(12)
            .frame(maxWidth: .infinity)
            .foregroundStyle(.white)
            .background {
                shape.fill(
                    LinearGradient(
                        colors: [
                            Color(red: 0.075, green: 0.035, blue: 0.022),
                            Color(red: 0.018, green: 0.012, blue: 0.010),
                            Color.black,
                            Color(red: 0.035, green: 0.015, blue: 0.008)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .shadow(color: .black.opacity(0.85), radius: 5, x: 0, y: 3)
            }
            .overlay {
                GeometryReader { geometry in
                    TimelineView(
                        .animation(
                            minimumInterval: LiquidFireConfiguration.frameInterval,
                            paused: reduceMotion ||
                                !animationEnabled || speed == 0
                        )
                    ) { frame in
                        let elapsed = LiquidFireClock.elapsed(at: frame.date)
                        let time = (reduceMotion ||
                            !animationEnabled || speed == 0)
                            ? 0.0 : elapsed * speed * LiquidFireConfiguration.timeMultiplier

                        let shader = ShaderLibrary.moltenLava(
                            .float2(geometry.size),
                            .float(Float(time)),
                            .float(Float(intensity)),
                            .float(reflectionsEnabled ? 1.0 : 0.0),
                            .float2(Float(geometry.frame(in: .global).minX), Float(geometry.frame(in: .global).minY)),
                            .float(LiquidFireConfiguration.cardHeat)
                        )

                        let border = LiquidFireOrganicBorder(
                            radius: min(cornerRadius, LiquidFireConfiguration.maximumCornerRadius),
                            phase: time
                        )

                        ZStack {
                            if reflectionsEnabled {
                                border
                                    .fill(Color(red: 0.85, green: 0.12, blue: 0.01), style: FillStyle(eoFill: true))

                                    .blur(radius: LiquidFireConfiguration.reflectionBlur)
                                    .opacity(LiquidFireConfiguration.reflectionOpacity * intensity)
                            }

                            border
                                .fill(Color.white, style: FillStyle(eoFill: true))
                                .colorEffect(shader)
                        }
                        .padding(1)
                    }
                }
                .allowsHitTesting(false)
            }
    }
}
