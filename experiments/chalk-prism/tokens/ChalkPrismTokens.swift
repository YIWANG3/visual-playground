import AppKit
import SwiftUI

// ============================================================================
// Chalk & Prism UI System — Adaptive Light & Dark SwiftUI Tokens (v1.1)
// Drop directly into Light Diffusion (macOS 14+) or TrackCrate (macOS 26+)
//
// Dark Mode  = Obsidian Chalkboard (#121214) + Warm Chalk (#F5EED8)
// Light Mode = Archival Sketchbook (#F5F2E8) + Charcoal Crayon (#1C1D22)
// ============================================================================

private func adaptiveColor(dark: (CGFloat, CGFloat, CGFloat), light: (CGFloat, CGFloat, CGFloat), alpha: CGFloat = 1.0) -> Color {
    Color(nsColor: NSColor(name: nil) { appearance in
        let isDark = appearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua
        let rgb = isDark ? dark : light
        return NSColor(srgbRed: rgb.0, green: rgb.1, blue: rgb.2, alpha: alpha)
    })
}

public enum CPColor {
    // 85% Quiet Surface Hierarchy (automatically adapts to macOS Light / Dark Mode!)
    public static let bgCanvas   = adaptiveColor(dark: (0.051, 0.055, 0.067), light: (0.910, 0.890, 0.851)) // #0D0E11 / #E8E3D9
    public static let bgBase     = adaptiveColor(dark: (0.071, 0.071, 0.078), light: (0.961, 0.949, 0.910)) // #121214 / #F5F2E8
    public static let bgPanel    = adaptiveColor(dark: (0.090, 0.094, 0.114), light: (0.929, 0.910, 0.863)) // #17181D / #EDE8DC
    public static let bgElevated = adaptiveColor(dark: (0.122, 0.129, 0.157), light: (1.000, 1.000, 1.000)) // #1F2128 / #FFFFFF
    public static let bgHover    = adaptiveColor(dark: (0.157, 0.169, 0.204), light: (0.886, 0.863, 0.816)) // #282B34 / #E2DCD0

    // Optional neutral darkroom photo well for color-accurate retouching even in Light Mode
    public static let photoDarkroomWell = Color(red: 0.094, green: 0.098, blue: 0.114) // #18191D
    public static let photoMidGrayWell  = Color(red: 0.839, green: 0.831, blue: 0.808) // #D6D4CE

    // 12% Warm Chalk (Dark) <-> Deep Charcoal Crayon (Light)
    public static let inkStrong    = adaptiveColor(dark: (1.000, 1.000, 1.000), light: (0.067, 0.071, 0.082)) // #FFFFFF / #111215
    public static let inkPrimary   = adaptiveColor(dark: (0.961, 0.933, 0.847), light: (0.110, 0.114, 0.133)) // #F5EED8 / #1C1D22
    public static let inkSecondary = adaptiveColor(dark: (0.643, 0.627, 0.584), light: (0.361, 0.353, 0.329)) // #A4A095 / #5C5A54
    public static let inkMuted     = adaptiveColor(dark: (0.427, 0.416, 0.384), light: (0.541, 0.525, 0.486)) // #6D6A62 / #8A867C

    // Mirrored Tactile Primary CTA (Warm Chalk on Dark / Deep Charcoal on Light)
    public static let ctaBackground = adaptiveColor(dark: (0.961, 0.933, 0.847), light: (0.110, 0.114, 0.133)) // #F5EED8 / #1C1D22
    public static let ctaForeground = adaptiveColor(dark: (0.071, 0.071, 0.078), light: (0.961, 0.933, 0.847)) // #121214 / #F5EED8

    public static let hairline       = inkPrimary.opacity(0.09)
    public static let hairlineSubtle = inkPrimary.opacity(0.15)
    public static let hairlineFocus  = inkPrimary.opacity(0.32)

    // 3% Living 7-Band Oil-Pastel Spectrum (AA-deepened ~12% in Light Mode!)
    public static let pastelRed    = adaptiveColor(dark: (0.922, 0.239, 0.192), light: (0.851, 0.176, 0.125)) // #EB3D31 / #D92D20
    public static let pastelOrange = adaptiveColor(dark: (0.961, 0.494, 0.145), light: (0.875, 0.392, 0.063)) // #F57E25 / #DF6410
    public static let pastelYellow = adaptiveColor(dark: (0.965, 0.792, 0.176), light: (0.769, 0.537, 0.016)) // #F6CA2D / #C48904
    public static let pastelGreen  = adaptiveColor(dark: (0.169, 0.722, 0.357), light: (0.106, 0.596, 0.278)) // #2BB85B / #1B9847
    public static let pastelCyan   = adaptiveColor(dark: (0.133, 0.714, 0.902), light: (0.047, 0.573, 0.761)) // #22B6E6 / #0C92C2
    public static let pastelBlue   = adaptiveColor(dark: (0.204, 0.420, 0.910), light: (0.145, 0.345, 0.831)) // #346BE8 / #2558D4
    public static let pastelViolet = adaptiveColor(dark: (0.643, 0.259, 0.902), light: (0.549, 0.180, 0.820)) // #A442E6 / #8C2ED1

    public static let afterFrameAccent     = pastelOrange
    public static let lightDiffusionAccent = pastelCyan
    public static let trackCrateAccent     = pastelViolet

    public static var spectrumGradient: LinearGradient {
        LinearGradient(
            colors: [pastelRed, pastelOrange, pastelYellow, pastelGreen, pastelCyan, pastelBlue, pastelViolet],
            startPoint: .leading,
            endPoint: .trailing
        )
    }
}

// MARK: - Adaptive Illustration Helper (Loads Dark Chalkboard or Light Sketchbook Twin)
public struct ChalkPrismIllustration: View {
    @Environment(\.colorScheme) private var colorScheme
    public let baseName: String // e.g. "18_ui_import_dropzone"

    public init(_ baseName: String) {
        self.baseName = baseName
    }

    public var body: some View {
        let assetName = colorScheme == .dark ? "dark_\(baseName)" : "light_\(baseName)"
        Image(assetName)
            .resizable()
            .scaledToFit()
            .chalkArtworkMelt()
    }
}

public struct ChalkArtworkMeltModifier: ViewModifier {
    public func body(content: Content) -> some View {
        content
            .mask(
                RadialGradient(
                    gradient: Gradient(stops: [
                        .init(color: .black, location: 0.0),
                        .init(color: .black, location: 0.72),
                        .init(color: .clear, location: 1.0),
                    ]),
                    center: .center,
                    startRadius: 10,
                    endRadius: 220
                )
            )
    }
}

public extension View {
    func chalkArtworkMelt() -> some View {
        modifier(ChalkArtworkMeltModifier())
    }

    func chalkPanelCard(cornerRadius: CGFloat = 14) -> some View {
        self
            .background(CPColor.bgPanel)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(CPColor.hairline, lineWidth: 1)
            )
    }

    func chalkDropzone(isTargeted: Bool, cornerRadius: CGFloat = 18) -> some View {
        self
            .background(CPColor.bgBase)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(
                        isTargeted ? CPColor.inkPrimary : CPColor.inkPrimary.opacity(0.24),
                        style: StrokeStyle(lineWidth: 1.5, dash: [7, 5])
                    )
            )
    }
}

public struct ChalkPrimaryButtonStyle: ButtonStyle {
    public init() {}
    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 13, weight: .semibold))
            .foregroundStyle(CPColor.ctaForeground)
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(CPColor.ctaBackground.opacity(configuration.isPressed ? 0.84 : 1.0))
            .clipShape(RoundedRectangle(cornerRadius: 9, style: .continuous))
            .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
    }
}

public struct ChalkKbdChip: View {
    public let keys: String
    public init(_ keys: String) { self.keys = keys }
    public var body: some View {
        Text(keys)
            .font(.system(size: 11, weight: .medium, design: .monospaced))
            .foregroundStyle(CPColor.inkSecondary)
            .padding(.horizontal, 6)
            .padding(.vertical, 2)
            .background(CPColor.inkPrimary.opacity(0.06))
            .clipShape(RoundedRectangle(cornerRadius: 5, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 5, style: .continuous)
                    .stroke(CPColor.hairline, lineWidth: 1)
            )
    }
}
