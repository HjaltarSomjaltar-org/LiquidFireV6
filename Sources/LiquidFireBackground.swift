import SwiftUI

struct LiquidFireBackground: View {
    @Environment(\.accessibilityReduceMotion)
    private var reduceMotion

    var body: some View {
        TimelineView(.animation(paused: reduceMotion)) { frame in
            let t = reduceMotion ? 0 :
                frame.date.timeIntervalSinceReferenceDate

            Canvas { context, size in
                for layer in 0..<6 {
                    var path = Path()

                    for x in stride(
                        from: 0.0,
                        through: Double(size.width),
                        by: 2.0
                    ) {
                        let y = Double(size.height) *
                            (0.15 + Double(layer) * 0.14)
                            + sin(x * 0.015 + t * 0.5
                            + Double(layer)) * 35
                            + sin(x * 0.035 - t * 0.3) * 12

                        let p = CGPoint(x: x, y: y)

                        if x == 0 {
                            path.move(to: p)
                        } else {
                            path.addLine(to: p)
                        }
                    }

                    context.drawLayer { glow in
                        glow.addFilter(.blur(radius: 18))
                        glow.stroke(
                            path,
                            with: .color(.red.opacity(0.35)),
                            lineWidth: 24
                        )
                    }

                    context.drawLayer { glow in
                        glow.addFilter(.blur(radius: 5))
                        glow.stroke(
                            path,
                            with: .color(.orange.opacity(0.3)),
                            lineWidth: 5
                        )
                    }
                }
            }
        }
        .background(Color.black)
        .ignoresSafeArea()
        .allowsHitTesting(false)
    }
}
