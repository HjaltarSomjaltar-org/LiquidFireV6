import SwiftUI

struct LiquidFireBackground: View {
    var body: some View {
        ZStack {
            Color.black

            RadialGradient(
                colors: [
                    Color(red: 0.18, green: 0.015, blue: 0),
                    Color.black
                ],
                center: .topLeading,
                startRadius: 0,
                endRadius: 280
            )
            .opacity(0.45)

            RadialGradient(
                colors: [
                    Color(red: 0.12, green: 0.008, blue: 0),
                    Color.clear
                ],
                center: .bottomTrailing,
                startRadius: 0,
                endRadius: 240
            )
            .opacity(0.40)
        }
        .ignoresSafeArea()
        .allowsHitTesting(false)
    }
}
ayer)) * 35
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
