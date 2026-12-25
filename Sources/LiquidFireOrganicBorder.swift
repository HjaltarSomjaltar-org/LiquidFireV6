import SwiftUI

struct LiquidFireOrganicBorder: Shape {
    var radius: CGFloat = 8
    var phase: Double = 0

    var animatableData: Double {
        get { phase }
        set { phase = newValue }
    }

    func path(in rect: CGRect) -> Path {
        let outer = rect.insetBy(dx: 1, dy: 1)
        let t = phase * 0.35

        let left = CGFloat(3.5 + 1.8 * sin(t))
        let right = CGFloat(3.5 + 1.8 * cos(t * 0.8))
        let top = CGFloat(3.5 + 1.6 * sin(t + 1.4))
        let bottom = CGFloat(3.5 + 1.6 * cos(t + 2.1))

        let inner = CGRect(
            x: outer.minX + left,
            y: outer.minY + top,
            width: max(0, outer.width - left - right),
            height: max(0, outer.height - top - bottom)
        )

        var path = LiquidFireOrganicShape(
            radius: radius
        ).path(in: outer)

        path.addPath(
            LiquidFireOrganicShape(
                radius: max(2, radius - 3)
            ).path(in: inner)
        )

        return path
    }
}
