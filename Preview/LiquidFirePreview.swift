import SwiftUI

struct LiquidFirePreview: View {
    var body: some View {
        ZStack {
            LiquidFireBackground()

            ScrollView {
                VStack(spacing: 16) {
                    Text("LIQUID FIRE V6")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(.orange)

                    HStack(spacing: 12) {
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
                                .font(.system(size: 32, weight: .bold))

                            LiquidFireTexture()
                                .frame(height: 24)
                        }
                    }

                    LiquidFireCard(cornerRadius: 20) {
                        LiquidFireTexture()
                            .frame(height: 140)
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

                    LiquidFireCard {
                        HStack {
                            ForEach(
                                ["house", "chart.bar", "plus.circle",
                                 "list.bullet", "gearshape"],
                                id: \.self
                            ) { icon in
                                Image(systemName: icon)
                                    .frame(maxWidth: .infinity)
                            }
                        }
                        .font(.system(size: 23))
                    }
                }
                .padding(18)
            }
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    LiquidFirePreview()
}
