import SwiftUI

struct LiquidFireCard<Content: View>: View {
    @Environment(\.accessibilityReduceMotion)
    private var reduceMotion

    var cornerRadius: CGFloat = 18
    var content: Content

    init(
        cornerRadius: CGFloat = 18,
        @ViewBuilder content: () -> Content
    ) {
        self.cornerRadius = cornerRadius
        self.content = content()
    }

    var body: some View {
        TimelineView(.animation(paused: reduceMotion)) { frame in
            let t = reduceMotion ? 0 :
                frame.date.timeIntervalSinceReferenceDate

            let shape = RoundedRectangle(
                cornerRadius: cornerRadius,
                style: .continuous
            )

            let lava = AngularGradient(
                colors: [
                    Color(red: 0.35, green: 0.01, blue: 0),
                    .red,
                    .orange,
                    .yellow,
                    .orange,
                    .red,
                    Color(red: 0.4, green: 0.02, blue: 0),
                    .orange,
                    .yellow,
                    .red
                ],
                center: .center,
                angle: .degrees(
                    t.truncatingRemainder(dividingBy: 12) * 30
                )
            )

            content
                .padding(12)
                .frame(maxWidth: .infinity)
                .foregroundStyle(.white)
                .background {
                    ZStack {
                        shape
                            .fill(Color.black)

                        shape
                            .stroke(lava, lineWidth: 12)
                            .blur(radius: 9)
                            .opacity(0.65)

                        shape
                            .strokeBorder(lava, lineWidth: 7)
                            .blur(radius: 4)
                            .clipShape(shape)

                        shape
                            .strokeBorder(lava, lineWidth: 2)
                    }
                }
        }
    }
}
