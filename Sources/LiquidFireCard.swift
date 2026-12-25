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
        let radius = min(cornerRadius, 8)
        let shape = RoundedRectangle(
            cornerRadius: radius,
            style: .continuous
        )

        content
            .padding(10)
            .frame(maxWidth: .infinity)
            .foregroundStyle(.white)
            .background {
                shape.fill(Color.black)
            }
            .overlay {
                TimelineView(
                    .animation(
                        minimumInterval: 1.0 / 24.0,
                        paused: reduceMotion || !animationEnabled || speed == 0
                    )
                ) { timeline in
                    Canvas { context, size in
                        let t = (reduceMotion || !animationEnabled || speed == 0) ? 0 :
                            timeline.date.timeIntervalSinceReferenceDate
                                 * (speed * 2.5)

                        let rect = CGRect(
                            origin: .zero,
                            size: size
                        ).insetBy(dx: 2, dy: 2)

                        let path = Path(
                            roundedRect: rect,
                            cornerRadius: radius
                        )

                        context.stroke(
                            path,
                            with: .color(
                                Color(red: 0.38, green: 0.025, blue: 0).opacity(intensity)
                            ),
                            lineWidth: 4
                        )


                        for i in 0..<240 {
                            let a = CGFloat(i) / 240
                            let b = min(1.0, CGFloat(i + 2) / 240)

                            let wave =
                                sin(Double(i) * 0.155 + t * 1.4) +
                                0.5 * sin(Double(i) * 0.435 - t * 0.9)

                            let heat = (wave + 1.5) / 3.0
                            let moltenColor = Color(
                                red: 0.35 + 0.65 * heat,
                                green: 0.015 + 0.42 * pow(heat, 3.0),
                                blue: 0.005 + 0.06 * pow(heat, 5.0)
                            )

                            let segment = path.trimmedPath(
                                from: a,
                                to: b
                            )

                            let width = CGFloat(
                                2.0 + heat * 1.8
                            )

                            context.stroke(
                                segment,
                                with: .color(moltenColor.opacity(intensity)),
                                style: StrokeStyle(
                                    lineWidth: width,
                                    lineCap: .round
                                )
                            )

                            if reflectionsEnabled && heat > 0.78 {
                                var glow = context
                                glow.addFilter(.blur(radius: 3))

                                glow.stroke(
                                    segment,
                                    with: .color(
                                        moltenColor.opacity(0.35 * intensity)
                                    ),
                                    lineWidth: width + 2
                                )
                            }
                        }
                    }
                }
                .allowsHitTesting(false)
            }
    }
}
