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
            .padding(10)
            .frame(maxWidth: .infinity)
            .foregroundStyle(.white)
            .background {
                shape.fill(Color.black)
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
                            .float(0.85)
                        )

                        ZStack {
                            if reflectionsEnabled {
                                shape
                                    .stroke(Color.white, lineWidth: 11)
                                    .colorEffect(shader)
                                    .blur(radius: 6)
                                    .opacity(0.42)
                            }

                            shape
                                .stroke(
                                    Color(red: 0.35, green: 0.015, blue: 0),
                                    lineWidth: 5
                                )
                                .opacity(intensity)

                            shape
                                .stroke(Color.white, lineWidth: 4)
                                .colorEffect(shader)
                        }
                        .padding(2)
                    }
                }
                .allowsHitTesting(false)
            }
    }
}
