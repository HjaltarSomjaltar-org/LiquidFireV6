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

                    let power = min(1.0, max(0.0, ambientIntensity))

                    for river in 0..<7 {
                        let seed = Double(river) * 2.37

                        for layer in 0..<5 {
                            var left: [CGPoint] = []
                            var right: [CGPoint] = []

                            let scale = 1.0 - Double(layer) * 0.18

                            for step in 0...120 {
                                let p = Double(step) / 120.0
                                let y = h * p

                                let drift = sin(p * 8 + seed + t * 0.35)
                                let ripple = sin(p * 23 - t * 0.55 + seed)
                                let detail = sin(p * 51 + t * 0.7)

                                let x = w * Double(river) / 6.0
                                    + drift * 38 + ripple * 17

                                let swell = sin(p * 17 + seed - t * 0.45)
                                let width = (16 + 10 * swell + 4 * detail) * scale

                                left.append(CGPoint(
                                    x: x - width,
                                    y: y
                                ))

                                right.append(CGPoint(
                                    x: x + width * (0.8 + 0.2 * ripple),
                                    y: y
                                ))
                            }

                            var ribbon = Path()
                            ribbon.addLines(left)
                            ribbon.addLines(Array(right.reversed()))
                            ribbon.closeSubpath()

                            let palette: [Color] = [
                                Color(red: 0.28, green: 0.008, blue: 0),
                                Color(red: 0.62, green: 0.025, blue: 0),
                                Color(red: 0.94, green: 0.10, blue: 0),
                                Color(red: 1.0, green: 0.34, blue: 0.01),
                                Color(red: 1.0, green: 0.72, blue: 0.12)
                            ]

                            let hot = palette[layer]
                            let cold = palette[max(0, layer - 2)]

                            if layer == 0 && reflectionsEnabled {
                                var glow = context
                                glow.addFilter(.blur(radius: 16))
                                glow.fill(
                                    ribbon,
                                    with: .color(Color.orange.opacity(0.35 * power))
                                )
                            }

                            context.fill(
                                ribbon,
                                with: .linearGradient(
                                    Gradient(colors: [
                                        cold.opacity(power),
                                        hot.opacity(power),
                                        cold.opacity(power),
                                        hot.opacity(power)
                                    ]),
                                    startPoint: CGPoint(x: 0, y: 0),
                                    endPoint: CGPoint(x: w, y: h)
                                )
                            )
                        }
                    }

                    for i in 0..<24 {
                        let seed = Double(i) * 2.19
                        let side = i % 2 == 0 ? 1.0 : -1.0
                        let x = side > 0 ? 0.0 : w
                        let y = h * Double(i) / 24.0

                        let reach = 25 + 18 * sin(t * 0.8 + seed)
                        let rise = 55 + 30 * sin(t * 0.6 + seed)
                        let curl = 14 * sin(t * 1.1 + seed)

                        var flame = Path()
                        flame.move(to: CGPoint(x: x, y: y + 22))

                        flame.addCurve(
                            to: CGPoint(x: x + side * reach, y: y - rise),
                            control1: CGPoint(x: x + side * 55, y: y + 5),
                            control2: CGPoint(x: x + side * curl, y: y - rise * 0.45)
                        )

                        flame.addCurve(
                            to: CGPoint(x: x, y: y + 22),
                            control1: CGPoint(x: x + side * 8, y: y - rise * 0.7),
                            control2: CGPoint(x: x + side * 20, y: y - 12)
                        )

                        flame.closeSubpath()

                        context.fill(
                            flame,
                            with: .linearGradient(
                                Gradient(colors: [
                                    Color(red: 0.75, green: 0.025, blue: 0).opacity(power),
                                    Color.orange.opacity(power),
                                    Color(red: 1, green: 0.65, blue: 0.08).opacity(power * 0.65),
                                    Color.clear
                                ]),
                                startPoint: CGPoint(x: x, y: y + 22),
                                endPoint: CGPoint(x: x + side * reach, y: y - rise)
                            )
                        )
                    }

                    for i in 0..<64 {
                        let seed = Double(i)
                        let drift = sin(seed * 4.71 + t * 0.18)
                        let x = w * (0.5 + 0.48 * drift)

                        let velocity = 9 + Double(i % 7) * 3
                        let travel = seed * 97 + t * velocity
                        let offset = travel.truncatingRemainder(
                            dividingBy: max(1, h)
                        )

                        let y = h - offset
                        let heat = 0.5 + 0.5 * sin(seed + t * 1.4)
                        let r = 0.6 + heat * 2.2

                        let ember = Path(ellipseIn: CGRect(
                            x: x, y: y, width: r, height: r
                        ))

                        let color = Color(
                            red: 1,
                            green: 0.18 + heat * 0.62,
                            blue: heat * 0.08
                        )

                        if reflectionsEnabled && heat > 0.85 {
                            var glow = context
                            glow.addFilter(.blur(radius: 3))
                            glow.fill(
                                ember,
                                with: .color(color.opacity(power))
                            )
                        }

                        context.fill(
                            ember,
                            with: .color(color.opacity(power * heat))
                        )
                    }
                }
            }
        }
        .ignoresSafeArea()
        .allowsHitTesting(false)
    }
}
