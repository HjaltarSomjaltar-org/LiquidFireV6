import SwiftUI

struct LiquidFireTexture: View {
    @Environment(\.accessibilityReduceMotion)
    private var reduceMotion

    var body: some View {
        TimelineView(.animation(paused: reduceMotion)) { frame in
            let t = reduceMotion ? 0 :
                frame.date.timeIntervalSinceReferenceDate

            Canvas { context, size in
                for layer in 0..<5 {
                    var path = Path()

                    for x in stride(
                        from: 0.0,
                        through: Double(size.width),
                        by: 1.5
                    ) {
                        let wave =
                            sin(x * 0.035 + t * 1.2
                                + Double(layer)) * 4
                            + sin(x * 0.08 - t * 0.7) * 2
                            + sin(x * 0.14 + t * 0.4) * 1.5

                        let y = Double(size.height) / 2
                            + wave
                            + Double(layer) * 1.4

                        let point = CGPoint(x: x, y: y)

                        if x == 0 {
                            path.move(to: point)
                        } else {
                            path.addLine(to: point)
                        }
                    }

                    let colors: [Color] = [
                        .red,
                        .orange,
                        .orange,
                        .yellow,
                        .white
                    ]

                    context.drawLayer { glow in
                        glow.addFilter(.blur(
                            radius: CGFloat(5 - layer)
                        ))

                        glow.stroke(
                            path,
                            with: .color(
                                colors[layer].opacity(0.75)
                            ),
                            style: StrokeStyle(
                                lineWidth: CGFloat(10 - layer * 2),
                                lineCap: .round,
                                lineJoin: .round
                            )
                        )
                    }
                }
            }
        }
        .allowsHitTesting(false)
    }
}
