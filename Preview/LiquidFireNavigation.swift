import SwiftUI

struct LiquidFireNavigation: View {
    @State private var selectedTab = ProcessInfo.processInfo.arguments.contains("-previewSettings") ? 4 : 0

    private let icons = [
        "house.fill",
        "clock",
        "plus.circle.fill",
        "slider.horizontal.3",
        "gearshape.fill"
    ]

    private let titles = [
        "Home", "History", "Add",
        "Adjust", "Settings"
    ]

    var body: some View {
        ZStack {
            if selectedTab != 4 {
                LiquidFireBackground()
                    .ignoresSafeArea()
            }
        VStack(spacing: 6) {
            Group {
                switch selectedTab {
                case 0:
                    LiquidFirePreview()
                case 4:
                    LiquidFireSettings()
                default:
                    ZStack {
                        Text(titles[selectedTab])
                            .font(.largeTitle.bold())
                            .foregroundStyle(.white)
                    }
                }
            }
            .frame(maxWidth: .infinity,
                   maxHeight: .infinity)

            VStack(spacing: 5) {
                LiquidFireTexture()
                    .frame(height: 5)
                HStack(spacing: 0) {
                    ForEach(0..<5, id: \.self) { index in
                        Button {
                            selectedTab = index
                        } label: {
                            VStack(spacing: 2) {
                                Image(systemName: icons[index])
                                    .font(.system(
                                        size: index == 2 ? 29 : 23
                                    ))

                                Text(titles[index])
                                    .font(.system(size: 11, weight: .medium))
                                Capsule()
                                    .fill(selectedTab == index ? Color.orange : Color.clear)
                                    .frame(width: 20, height: 2)
                                    .shadow(color: selectedTab == index ? .orange.opacity(0.7) : .clear, radius: 3)
                            }
                            .foregroundStyle(
                                selectedTab == index
                                ? Color.orange : Color.white
                            )
                            .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(.vertical, 7)
            .background(
                LinearGradient(
                    colors: [
                        Color.black.opacity(0.35),
                        Color.black.opacity(0.72)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .background {
                if selectedTab == 4 {
                    LiquidFireTexture()
                        .opacity(0.55)
                        .allowsHitTesting(false)
                }
            }
            .padding(.horizontal, 6)
            .padding(.bottom, 2)
        }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black.ignoresSafeArea())
        .preferredColorScheme(.dark)
    }
}
