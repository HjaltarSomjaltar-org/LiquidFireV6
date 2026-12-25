import SwiftUI

struct LiquidFireTexture: View {
    @Environment(\.accessibilityReduceMotion)
    private var reduceMotion

    @AppStorage("fireAnimations")
    private var animationEnabled = true

    @AppStorage("fireReflections")
    private var reflectionsEnabled = true

    @AppStorage("fireIntensity")
    private var intensity = 0.65

    @AppStorage("fireSpeed")
    private var speed = 0.40


    var body: some View {
        GeometryReader { geometry in
            TimelineView(
                .animation(
                    minimumInterval: 1.0 / 30.0,
                    paused: reduceMotion ||
                        !animationEnabled || speed == 0
                )
            ) { frame in
                let elapsed = LiquidFireClock.elapsed(at: frame.date)
                let time = (reduceMotion ||
                    !animationEnabled || speed == 0)
                    ? 0.0 : elapsed * speed * 2.5

                Rectangle()
                    .fill(Color.black)
                    .colorEffect(
                        ShaderLibrary.moltenLava(
                            .float2(geometry.size),
                            .float(Float(time)),
                            .float(Float(intensity)),
                            .float(reflectionsEnabled ? 1.0 : 0.0),
                            .float2(Float(geometry.frame(in: .global).minX), Float(geometry.frame(in: .global).minY)),
                            .float(0.15)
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
