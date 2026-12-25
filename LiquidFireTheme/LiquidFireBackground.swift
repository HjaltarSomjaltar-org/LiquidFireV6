import SwiftUI

struct LiquidFireBackground: View {
    @Environment(\.accessibilityReduceMotion)
    private var reduceMotion

    @AppStorage("fireAnimations")
    private var animationEnabled = LiquidFireConfiguration.animationsEnabled

    @AppStorage("fireReflections")
    private var reflectionsEnabled = LiquidFireConfiguration.reflectionsEnabled

    @AppStorage("fireSpeed")
    private var speed = LiquidFireConfiguration.speed

    @AppStorage("ambientFireIntensity")
    private var ambientIntensity = LiquidFireConfiguration.ambientIntensity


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
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .colorEffect(
                        ShaderLibrary.moltenLava(
                            .float2(geometry.size),
                            .float(Float(time)),
                            .float(Float(ambientIntensity * LiquidFireConfiguration.ambientBrightness)),
                            .float(reflectionsEnabled ? 1.0 : 0.0),
                            .float2(Float(geometry.frame(in: .global).minX), Float(geometry.frame(in: .global).minY)),
                            .float(LiquidFireConfiguration.backgroundHeat)
                        )
                    )
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .ignoresSafeArea(.container, edges: .all)
        .allowsHitTesting(false)
    }
}
