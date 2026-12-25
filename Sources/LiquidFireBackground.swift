import SwiftUI

struct LiquidFireBackground: View {
    @Environment(\.accessibilityReduceMotion)
    private var reduceMotion

    @AppStorage("fireAnimations")
    private var animationEnabled = true

    @AppStorage("fireReflections")
    private var reflectionsEnabled = true

    @AppStorage("fireSpeed")
    private var speed = 0.40

    @AppStorage("ambientFireIntensity")
    private var ambientIntensity = 0.85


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
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .colorEffect(
                        ShaderLibrary.moltenLava(
                            .float2(geometry.size),
                            .float(Float(time)),
                            .float(Float(ambientIntensity * 0.80)),
                            .float(reflectionsEnabled ? 1.0 : 0.0),
                            .float2(Float(geometry.frame(in: .global).minX), Float(geometry.frame(in: .global).minY)),
                            .float(0.0)
                        )
                    )
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .ignoresSafeArea(.container, edges: .all)
        .allowsHitTesting(false)
    }
}
