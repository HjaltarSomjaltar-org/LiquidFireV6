import SwiftUI

struct LiquidFirePreview: View {
    var body: some View {
        ZStack {
            LiquidFireBackground()

            ScrollView {
                VStack(spacing: 6) {
                    Text("LIQUID FIRE V7")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundStyle(.orange)

                    HStack(spacing: 6) {
                        LiquidFireCard {
                            Text("Widget 1")
                        }

                        LiquidFireCard {
                            Text("Widget 2")
                        }
                    }

                    LiquidFireCard(cornerRadius: 22) {
                        VStack(spacing: 6) {
                            Text("Liquid Fire")
                                .font(.system(size: 34, weight: .bold))

                            LiquidFireTexture()
                                .frame(height: 24)
                        }
                    }

                    LiquidFireCard(cornerRadius: 20) {
                        LiquidFireTexture()
                            .frame(height: 120)
                    }

                    ForEach(1...4, id: \.self) { item in
                        LiquidFireCard(cornerRadius: 14) {
                            HStack {
                                Text("Settings \(item)")
                                Spacer()
                                Image(systemName: "chevron.right")
                            }
                        }
                    }

                }
                .padding(6)
            }
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    LiquidFirePreview()
}
