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
