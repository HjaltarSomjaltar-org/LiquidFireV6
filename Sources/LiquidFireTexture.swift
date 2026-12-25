import SwiftUI

struct LiquidFireTexture: View {
    @Environment(\.accessibilityReduceMotion)
    private var reduceMotion
    @AppStorage("fireAnimations") private var animationEnabled = true
    @AppStorage("fireReflections") private var reflectionsEnabled = true
    @AppStorage("fireIntensity") private var intensity = 0.65
    @AppStorage("fireSpeed") private var speed = 0.40

    var body: some View {
        TimelineView(
            .animation(
                minimumInterval: 1.0 / 24.0,
                paused: reduceMotion || !animationEnabled || speed == 0
            )
        ) { frame in
            let t = (reduceMotion || !animationEnabled || speed == 0) ? 0 :
                frame.date.timeIntervalSinceReferenceDate
                     * (speed * 2.5)

            Canvas { context, size in
                let w = Double(size.width)
                let h = Double(size.height)

                for layer in 0..<7 {
                    var path = Path()
                    let phase = Double(layer) * 0.67

                    for x in stride(
                        from: 0.0,
                        through: w,
                        by: 2.0
                    ) {
                        let wave =
                            sin(x * 0.026 + t * 0.65 + phase)
                            + 0.45 * sin(x * 0.073 - t * 0.4)
                            + 0.30 * sin(x * 0.13 + phase + t * 0.21)
                            + 0.16 * sin(x * 0.29 - t * 0.32 + phase)

                        let y = h * 0.5
                            + wave * h * 0.18
                            + Double(layer - 3) * h * 0.045

                        let point = CGPoint(x: x, y: y)

                        if x == 0 {
                            path.move(to: point)
                        } else {
                            path.addLine(to: point)
                        }
                    }

                    let colors: [Color] = [
                        Color(red: 0.18, green: 0.005, blue: 0),
                        Color(red: 0.38, green: 0.015, blue: 0),
                        Color(red: 0.65, green: 0.035, blue: 0),
                        Color(red: 0.90, green: 0.08, blue: 0),
                        Color(red: 1.0, green: 0.24, blue: 0.01),
                        Color(red: 1.0, green: 0.30, blue: 0.02),
                        Color(red: 1.0, green: 0.48, blue: 0.04)
                    ]

                    let thickness = max(
                        1.0,
                        h * (0.32 - Double(layer) * 0.045)
                    )

                    context.drawLayer { liquid in
                        liquid.addFilter(
                            .blur(radius: CGFloat(6 - layer) * (reflectionsEnabled ? 0.65 : 0.0))
                        )

                        liquid.stroke(
                            path,
                            with: .color(colors[layer].opacity(intensity)),
                            style: StrokeStyle(
                                lineWidth: CGFloat(thickness),
                                lineCap: .round,
                                lineJoin: .round
                            )
                        )
                    }
                }
            }
        }
        .allowsHitTesting(false)
        .clipped()
    }
}
