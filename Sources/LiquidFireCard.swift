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
        let radius = min(cornerRadius, 14)
        let shape = RoundedRectangle(
            cornerRadius: radius,
            style: .continuous
        )

        content
            .padding(12)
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
                                .truncatingRemainder(dividingBy: 120) * (speed * 2.5)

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

                        let colors: [Color] = [
                            Color(red: 0.55, green: 0.025, blue: 0),
                            Color(red: 0.95, green: 0.10, blue: 0),
                            Color(red: 1.0, green: 0.32, blue: 0.015),
                            Color(red: 1.0, green: 0.65, blue: 0.12)
                        ]

                        for i in 0..<120 {
                            let a = CGFloat(i) / 120
                            let b = CGFloat(i + 1) / 120

                            let wave =
                                sin(Double(i) * 0.31 + t * 1.4) +
                                0.5 * sin(Double(i) * 0.87 - t * 0.9)

                            let heat = (wave + 1.5) / 3.0
                            let index = min(3, max(0, Int(heat * 4)))

                            let segment = path.trimmedPath(
                                from: a,
                                to: b
                            )

                            let width = CGFloat(
                                1.2 + heat * 2.8
                            )

                            context.stroke(
                                segment,
                                with: .color(colors[index].opacity(intensity)),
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
                                        colors[index].opacity(0.35 * intensity)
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
