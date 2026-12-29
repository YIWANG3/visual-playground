import SwiftUI

// ============================================================================
// Chalk & Prism UI System — Production SwiftUI Design Tokens (v1.0)
// Drop directly into Light Diffusion (macOS 14+) or TrackCrate (macOS 26+)
// Rule: 85% Obsidian Neutral · 12% Warm Chalk · 3% Living Oil-Pastel
// ============================================================================

public enum CPColor {
    // 85% Quiet Obsidian Darkroom Surfaces
    public static let bgCanvas   = Color(red: 0.051, green: 0.055, blue: 0.067) // #0D0E11
    public static let bgBase     = Color(red: 0.071, green: 0.071, blue: 0.078) // #121214 (Matches all 24 illustrations!)
    public static let bgPanel    = Color(red: 0.090, green: 0.094, blue: 0.114) // #17181D
    public static let bgElevated = Color(red: 0.122, green: 0.129, blue: 0.157) // #1F2128
    public static let bgHover    = Color(red: 0.157, green: 0.169, blue: 0.204) // #282B34

    // 12% Warm Chalk Typography & Hairlines
    public static let chalkStrong    = Color.white
    public static let chalkPrimary   = Color(red: 0.961, green: 0.933, blue: 0.847) // #F5EED8
    public static let chalkSecondary = Color(red: 0.643, green: 0.627, blue: 0.584) // #A4A095
    public static let chalkMuted     = Color(red: 0.427, green: 0.416, blue: 0.384) // #6D6A62
    public static let hairline       = chalkPrimary.opacity(0.09)
    public static let hairlineSubtle = chalkPrimary.opacity(0.15)
    public static let hairlineFocus  = chalkPrimary.opacity(0.30)

    // 3% Living 7-Band Oil-Pastel Spectrum
    public static let pastelRed    = Color(red: 0.922, green: 0.239, blue: 0.192) // #EB3D31
    public static let pastelOrange = Color(red: 0.961, green: 0.494, blue: 0.145) // #F57E25 (AfterFrame)
    public static let pastelYellow = Color(red: 0.965, green: 0.792, blue: 0.176) // #F6CA2D (Stars)
    public static let pastelGreen  = Color(red: 0.169, green: 0.722, blue: 0.357) // #2BB85B (Pick/Success)
    public static let pastelCyan   = Color(red: 0.133, green: 0.714, blue: 0.902) // #22B6E6 (Light Diffusion)
    public static let pastelBlue   = Color(red: 0.204, green: 0.420, blue: 0.910) // #346BE8
    public static let pastelViolet = Color(red: 0.643, green: 0.259, blue: 0.902) // #A442E6 (TrackCrate)

    // Per-App Semantic Accents
    public static let afterFrameAccent     = pastelOrange
    public static let lightDiffusionAccent = pastelCyan
    public static let trackCrateAccent     = pastelViolet

    // Signature Oil-Pastel Spectrum Gradient (Reserved for AI / Progress / Active Playback)
    public static let spectrumGradient = LinearGradient(
        colors: [pastelRed, pastelOrange, pastelYellow, pastelGreen, pastelCyan, pastelBlue, pastelViolet],
        startPoint: .leading,
        endPoint: .trailing
    )
}

// MARK: - Seamless Chalkboard Artwork Mask
/// Melts any of the 24 #121214 conceptual illustrations cleanly into `CPColor.bgBase` with zero hard rectangle edge.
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

    /// Standard darkroom card container with warm chalk hairline border
    func chalkPanelCard(cornerRadius: CGFloat = 14) -> some View {
        self
            .background(CPColor.bgPanel)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(CPColor.hairline, lineWidth: 1)
            )
    }

    /// Hand-drawn dashed chalk drop-zone border
    func chalkDropzone(isTargeted: Bool, cornerRadius: CGFloat = 18) -> some View {
        self
            .background(CPColor.bgBase)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(
                        isTargeted ? CPColor.chalkPrimary : CPColor.chalkPrimary.opacity(0.22),
                        style: StrokeStyle(lineWidth: 1.5, dash: [7, 5])
                    )
            )
    }
}

// MARK: - Warm Chalk Primary Button Style
public struct ChalkPrimaryButtonStyle: ButtonStyle {
    public init() {}
    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 13, weight: .semibold))
            .foregroundStyle(CPColor.bgBase)
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(CPColor.chalkPrimary.opacity(configuration.isPressed ? 0.84 : 1.0))
            .clipShape(RoundedRectangle(cornerRadius: 9, style: .continuous))
            .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
    }
}

// MARK: - Monospace Keyboard Shortcut Badge
public struct ChalkKbdChip: View {
    public let keys: String
    public init(_ keys: String) { self.keys = keys }
    public var body: some View {
        Text(keys)
            .font(.system(size: 11, weight: .medium, design: .monospaced))
            .foregroundStyle(CPColor.chalkSecondary)
            .padding(.horizontal, 6)
            .padding(.vertical, 2)
            .background(CPColor.chalkPrimary.opacity(0.06))
            .clipShape(RoundedRectangle(cornerRadius: 5, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 5, style: .continuous)
                    .stroke(CPColor.hairline, lineWidth: 1)
            )
    }
}
