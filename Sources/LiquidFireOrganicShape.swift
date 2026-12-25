import SwiftUI

struct LiquidFireOrganicShape: Shape {
    var radius: CGFloat = 8

    func path(in rect: CGRect) -> Path {
        let w = rect.width
        let h = rect.height
        let r = min(radius, min(w, h) / 4)
        let d = min(2.5, h * 0.035)

        var p = Path()

        p.move(to: CGPoint(x: r, y: d))

        p.addQuadCurve(
            to: CGPoint(x: w - r, y: 0),
            control: CGPoint(x: w * 0.48, y: -d)
        )

        p.addQuadCurve(
            to: CGPoint(x: w, y: r),
            control: CGPoint(x: w, y: 0)
        )

        p.addQuadCurve(
            to: CGPoint(x: w - d, y: h - r),
            control: CGPoint(x: w - d * 2, y: h * 0.55)
        )

        p.addQuadCurve(
            to: CGPoint(x: w - r, y: h - d),
            control: CGPoint(x: w, y: h)
        )

        p.addQuadCurve(
            to: CGPoint(x: r, y: h),
            control: CGPoint(x: w * 0.43, y: h - d * 2)
        )

        p.addQuadCurve(
            to: CGPoint(x: d, y: h - r),
            control: CGPoint(x: 0, y: h)
        )

        p.addQuadCurve(
            to: CGPoint(x: 0, y: r),
            control: CGPoint(x: d * 2, y: h * 0.42)
        )

        p.addQuadCurve(
            to: CGPoint(x: r, y: d),
            control: CGPoint(x: 0, y: 0)
        )

        p.closeSubpath()

        return p.applying(CGAffineTransform(translationX: rect.minX, y: rect.minY))
    }
}
