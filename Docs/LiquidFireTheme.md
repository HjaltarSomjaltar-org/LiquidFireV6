# LiquidFireTheme V15

## Overview

Reusable visual theme built with SwiftUI and Metal.
Inspired by volcanic rock and animated molten lava.

## Requirements

- iOS 17.0 or later
- SwiftUI
- Metal shader support
- Xcode with iOS 17 SDK or later

## Components

- LiquidFireConfiguration: shared visual defaults
- LiquidFireBackground: animated volcanic background
- LiquidFireCard: organic obsidian surface
- LiquidFireTexture: animated molten lava texture
- LiquidFireOrganicShape: asymmetric surface geometry
- LiquidFireOrganicBorder: variable-width border
- LiquidFireClock: shared animation time reference
- LiquidFire.metal: procedural lava shader

## Architecture

The theme is independent of application business logic.
All rendering components are decorative.
User preferences persist through AppStorage.

The Metal file is compiled in the application target.
The theme does not require external image assets
or third-party libraries.

## Accessibility

Supports Reduce Motion.
Animations and reflections can be disabled.
Text contrast requires validation in each layout.

## SwiftUI usage example

```swift
import SwiftUI

struct ThemeExample: View {
    var body: some View {
        ZStack {
            LiquidFireBackground()

            VStack(spacing: 10) {
                LiquidFireCard(cornerRadius: 8) {
                    Text("Liquid Fire")
                        .font(.title.bold())
                }

                LiquidFireCard {
                    LiquidFireTexture()
                        .frame(height: 160)
                }
            }
            .padding(10)
        }
        .preferredColorScheme(.dark)
    }
}
```

## Configuration

Visual defaults are defined in
LiquidFireConfiguration.swift.

- Card intensity: 0.65
- Ambient intensity: 0.85
- Animation speed: 0.40
- Target frame rate: 30 FPS
- Animations: enabled
- Reflections: enabled
- Maximum card corner radius: 8 pt

Existing AppStorage values override user defaults.

## Persistent preferences

AppStorage keys and default values:

- fireAnimations: true
- fireReflections: true
- fireIntensity: 0.65
- fireSpeed: 0.40
- ambientFireIntensity: 0.85

Intensity and speed use normalized values from 0 to 1.

## Rendering

The theme uses procedural Metal rendering.
A shared clock synchronizes animated surfaces.
TimelineView requests updates at 30 FPS.
Actual frame rate depends on device performance.

Animations respect the system Reduce Motion setting.
Decorative overlays do not intercept touch events.

## Build and validation

The standalone demo uses XcodeGen.
Generate the project with xcodegen generate.
Build using the LiquidFireV6 scheme.

## Device testing checklist

- Verify animation smoothness.
- Measure GPU utilization and battery consumption.
- Check thermal behavior during extended use.
- Verify text contrast and accessibility.
- Test different screen sizes and orientations.
- Test all visual preference controls.
- Check for redundant background rendering.

## Scope

This package contains visual components only.
It contains no medical or application business logic.
Production use requires independent developer review.
