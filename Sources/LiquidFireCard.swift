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

                        let power = min(1.0, max(0.0, intensity))

                        if reflectionsEnabled {
                            var glow = context
                            glow.addFilter(.blur(radius: 5))
                            glow.stroke(
                                path,
                                with: .color(Color.orange.opacity(0.28 * power)),
                                lineWidth: 7
                            )
                        }

                        context.stroke(
                            path,
                            with: .color(
                                Color(red: 0.30, green: 0.008, blue: 0)
                                    .opacity(power)
                            ),
                            lineWidth: 5
                        )

                        for i in 0..<96 {
                            let p = Double(i) / 96.0
                            let angle = p * 2.0 * Double.pi

                            let wave = sin(angle * 5 + t * 1.2)
                            let ripple = sin(angle * 13 - t * 0.8)
                            let detail = sin(angle * 23 + t * 0.5)

                            let heat = min(1.0, max(0.0,
                                0.5 + wave * 0.28
                                + ripple * 0.15 + detail * 0.07
                            ))

                            let a = CGFloat(i) / 96.0
                            let b = min(1.0, CGFloat(i + 2) / 96.0)

                            let segment = path.trimmedPath(
                                from: a,
                                to: b
                            )

                            let molten = Color(
                                red: 0.48 + 0.52 * heat,
                                green: 0.012 + 0.58 * pow(heat, 2.8),
                                blue: 0.003 + 0.10 * pow(heat, 4)
                            )

                            let width = CGFloat(2.0 + heat * 2.6)

                            context.stroke(
                                segment,
                                with: .color(molten.opacity(power)),
                                style: StrokeStyle(
                                    lineWidth: width,
                                    lineCap: .round,
                                    lineJoin: .round
                                )
                            )

                            if heat > 0.72 {
                                context.stroke(
                                    segment,
                                    with: .color(
                                        Color(red: 1, green: 0.78, blue: 0.22)
                                            .opacity(power * heat * 0.65)
                                    ),
                                    style: StrokeStyle(
                                        lineWidth: 0.8,
                                        lineCap: .round
                                    )
                                )
                            }
                        }
                    }
                }
                .allowsHitTesting(false)
            }
    }
}
