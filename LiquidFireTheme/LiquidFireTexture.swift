import SwiftUI

struct LiquidFireTexture: View {
    @Environment(\.accessibilityReduceMotion)
    private var reduceMotion

    @AppStorage("fireAnimations")
    private var animationEnabled = LiquidFireConfiguration.animationsEnabled

    @AppStorage("fireReflections")
    private var reflectionsEnabled = LiquidFireConfiguration.reflectionsEnabled

    @AppStorage("fireIntensity")
    private var intensity = LiquidFireConfiguration.intensity

    @AppStorage("fireSpeed")
    private var speed = LiquidFireConfiguration.speed


    var body: some View {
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

                Rectangle()
                    .fill(Color.black)
                    .colorEffect(
                        ShaderLibrary.moltenLava(
                            .float2(geometry.size),
                            .float(Float(time)),
                            .float(Float(intensity)),
                            .float(reflectionsEnabled ? 1.0 : 0.0),
                            .float2(Float(geometry.frame(in: .global).minX), Float(geometry.frame(in: .global).minY)),
                            .float(LiquidFireConfiguration.textureHeat)
                        )
                    )
                    .clipShape(
                        LiquidFireOrganicShape(radius: 6)
                    )
            }
        }
        .allowsHitTesting(false)
        .clipped()
    }
}
