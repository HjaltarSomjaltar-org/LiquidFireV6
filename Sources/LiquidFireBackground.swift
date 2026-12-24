import SwiftUI

struct LiquidFireBackground: View {
    @AppStorage("fireReflections") private var reflectionsEnabled = true
    @AppStorage("fireIntensity") private var intensity = 0.65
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
            .opacity(reflectionsEnabled ? 0.45 * intensity : 0)

            RadialGradient(
                colors: [
                    Color(red: 0.12, green: 0.008, blue: 0),
                    Color.clear
                ],
                center: .bottomTrailing,
                startRadius: 0,
                endRadius: 240
            )
            .opacity(reflectionsEnabled ? 0.40 * intensity : 0)
        }
        .ignoresSafeArea()
        .allowsHitTesting(false)
    }
}
