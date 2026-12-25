import SwiftUI

struct LiquidFireCard<Content: View>: View {
    @Environment(\.accessibilityReduceMotion)
    private var reduceMotion
    @AppStorage("fireAnimations") private var animationEnabled = true
    @AppStorage("fireReflections") private var reflectionsEnabled = true
    @AppStorage("fireIntensity") private var intensity = 0.65
    @AppStorage("fireSpeed") private var speed = 0.40

    let cornerRadius: CGFloat
    let content: Content

    init(
        cornerRadius: CGFloat = 12,
        @ViewBuilder content: () -> Content
    ) {
        self.cornerRadius = cornerRadius
        self.content = content()
    }


    var body: some View {
        let shape = LiquidFireOrganicShape(
            radius: min(cornerRadius, 8)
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
                            minimumInterval: 1.0 / 30.0,
                            paused: reduceMotion ||
                                !animationEnabled || speed == 0
                        )
                    ) { frame in
                        let elapsed = LiquidFireClock.elapsed(at: frame.date)
                        let time = (reduceMotion ||
                            !animationEnabled || speed == 0)
                            ? 0.0 : elapsed * speed * 2.5

                        let shader = ShaderLibrary.moltenLava(
                            .float2(geometry.size),
                            .float(Float(time)),
                            .float(Float(intensity)),
                            .float(reflectionsEnabled ? 1.0 : 0.0),
                            .float2(Float(geometry.frame(in: .global).minX), Float(geometry.frame(in: .global).minY)),
                            .float(1.0)
                        )

                        let border = LiquidFireOrganicBorder(
                            radius: min(cornerRadius, 8),
                            phase: time
                        )

                        ZStack {
                            if reflectionsEnabled {
                                border
                                    .fill(Color(red: 0.85, green: 0.12, blue: 0.01), style: FillStyle(eoFill: true))

                                    .blur(radius: 4)
                                    .opacity(0.38 * intensity)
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
