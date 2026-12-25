import SwiftUI

enum LiquidFireConfiguration {

    // Default user preferences
    static let animationsEnabled = true
    static let reflectionsEnabled = true
    static let intensity = 0.65
    static let ambientIntensity = 0.85
    static let speed = 0.40

    // Rendering
    static let framesPerSecond = 30.0
    static let timeMultiplier = 2.5
    static let ambientBrightness = 0.80

    // Surface heat
    static let backgroundHeat: Float = 0.0
    static let cardHeat: Float = 1.0
    static let textureHeat: Float = 0.15

    // Card geometry
    static let defaultCornerRadius: CGFloat = 12
    static let maximumCornerRadius: CGFloat = 8

    // Reflections
    static let reflectionBlur: CGFloat = 4
    static let reflectionOpacity = 0.46

    static var frameInterval: Double {
        1.0 / framesPerSecond
    }
}
