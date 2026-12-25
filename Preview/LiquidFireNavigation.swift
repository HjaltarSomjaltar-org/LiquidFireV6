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
                    .frame(height: 3)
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
            .background(Color.black.opacity(0.82))
            .padding(.horizontal, 6)
            .padding(.bottom, 2)
        }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black.ignoresSafeArea())
        .preferredColorScheme(.dark)
    }
}
