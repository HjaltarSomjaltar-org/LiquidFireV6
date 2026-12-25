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
        ZStack {
            Color.black

            TimelineView(
                .animation(
                    minimumInterval: 1.0 / 24.0,
                    paused: reduceMotion ||
                        !animationEnabled || speed == 0
                )
            ) { frame in
                let t = (reduceMotion ||
                    !animationEnabled || speed == 0) ? 0 :
                    frame.date.timeIntervalSinceReferenceDate
                    * speed * 2.5

                Canvas { context, size in
                    let w = Double(size.width)
                    let h = Double(size.height)

                    for river in 0..<6 {
                        var path = Path()
                        let phase = Double(river) * 1.73

                        for y in stride(from: 0.0, through: h, by: 3.0) {
                            let wave = sin(y * 0.018 + t * 0.6 + phase)
                            let detail = sin(y * 0.047 - t * 0.4 + phase)
                            let x = w * Double(river) / 5.0
                                + wave * 28 + detail * 12

                            let point = CGPoint(x: x, y: y)

                            if y == 0 {
                                path.move(to: point)
                            } else {
                                path.addLine(to: point)
                            }
                        }

                        if reflectionsEnabled {
                            var glow = context
                            glow.addFilter(.blur(radius: 12))
                            glow.stroke(
                                path,
                                with: .color(Color.orange.opacity(0.55 * ambientIntensity)),
                                lineWidth: 24
                            )
                        }

                        let layers: [(Double, Color)] = [
                            (34, Color(red: 0.30, green: 0.008, blue: 0)),
                            (20, Color(red: 0.65, green: 0.025, blue: 0)),
                            (10, Color(red: 0.95, green: 0.12, blue: 0)),
                            (4, Color(red: 1, green: 0.42, blue: 0.015)),
                            (1.5, Color(red: 1, green: 0.78, blue: 0.18))
                        ]

                        for (width, color) in layers {
                            context.stroke(
                                path,
                                with: .color(color.opacity(ambientIntensity)),
                                style: StrokeStyle(
                                    lineWidth: CGFloat(width),
                                    lineCap: .round,
                                    lineJoin: .round
                                )
                            )
                        }
                    }

                    for i in 0..<18 {
                        let phase = Double(i) * 1.91
                        let y = h * Double(i) / 18.0
                        let sway = sin(t * 0.8 + phase) * 14
                        let length = 35 + 22 * sin(t + phase)
                        let x = i % 2 == 0 ? 0.0 : w
                        let dir = i % 2 == 0 ? 1.0 : -1.0

                        var flame = Path()
                        flame.move(to: CGPoint(x: x, y: y))
                        flame.addQuadCurve(
                            to: CGPoint(x: x + dir * length, y: y - 45),
                            control: CGPoint(x: x + dir * 55, y: y + sway)
                        )
                        flame.addQuadCurve(
                            to: CGPoint(x: x, y: y + 25),
                            control: CGPoint(x: x + dir * 12, y: y - 10)
                        )
                        flame.closeSubpath()

                        context.fill(
                            flame,
                            with: .linearGradient(
                                Gradient(colors: [
                                    Color.red.opacity(ambientIntensity),
                                    Color.orange.opacity(ambientIntensity),
                                    Color.yellow.opacity(0.7 * ambientIntensity)
                                ]),
                                startPoint: CGPoint(x: x, y: y + 25),
                                endPoint: CGPoint(x: x + dir * length, y: y - 45)
                            )
                        )
                    }

                    for i in 0..<48 {
                        let p = Double(i)
                        let x = w * (0.5 + 0.48 * sin(p * 7.31 + t * 0.12))
                        let offset = (p * 73 + t * 16).truncatingRemainder(dividingBy: max(1, h))
                        let y = h - offset
                        let r = 0.8 + 1.5 * abs(sin(p + t))

                        context.fill(
                            Path(ellipseIn: CGRect(x: x, y: y, width: r, height: r)),
                            with: .color(Color.orange.opacity(ambientIntensity))
                        )
                    }
                }
            }
        }
        .ignoresSafeArea()
        .allowsHitTesting(false)
    }
}
