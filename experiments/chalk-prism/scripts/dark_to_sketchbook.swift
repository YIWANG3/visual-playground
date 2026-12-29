import AppKit
import Foundation
import ImageIO

let args = Array(CommandLine.arguments.dropFirst())
guard args.count == 2 else {
    fputs("Usage: dark_to_sketchbook <input_dark.jpg> <output_light.jpg>\n", stderr)
    exit(1)
}
let inPath = args[0]
let outPath = args[1]

let space = CGColorSpace(name: CGColorSpace.sRGB)!
let src = CGImageSourceCreateWithURL(URL(fileURLWithPath: inPath) as CFURL, nil)!
let img = CGImageSourceCreateImageAtIndex(src, 0, nil)!
let w = img.width
let h = img.height

var bytes = [UInt8](repeating: 0, count: w * h * 4)
do {
    let ctx = CGContext(
        data: &bytes, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w * 4, space: space,
        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
    ctx.draw(img, in: CGRect(x: 0, y: 0, width: w, height: h))
}

@inline(__always)
func hash2D(_ x: Int, _ y: Int) -> Float {
    var n = UInt32(truncatingIfNeeded: x &* 374761393 &+ y &* 668265263)
    n = (n ^ (n >> 13)) &* 1274126177
    return Float((n ^ (n >> 16)) & 0xFFFF) / 65535.0
}

// Target warm archival cotton sketchbook paper #F5F2E9 (matches light_01..03!)
let paperR: Float = 245.0
let paperG: Float = 242.0
let paperB: Float = 232.0
// Deep charcoal graphite crayon ink #1C1D22
let inkR: Float = 26.0
let inkG: Float = 27.0
let inkB: Float = 31.0

var out = [UInt8](repeating: 255, count: w * h * 4)

for y in 0..<h {
    for x in 0..<w {
        let idx = (y * w + x) * 4
        let r = Float(bytes[idx])
        let g = Float(bytes[idx + 1])
        let b = Float(bytes[idx + 2])

        // Subtract dark chalkboard base floor (~18)
        let dr = max(0, r - 17.0)
        let dg = max(0, g - 17.0)
        let db = max(0, b - 19.0)
        let mx = max(dr, max(dg, db))
        let mn = min(dr, min(dg, db))
        let chroma = mx - mn
        let luma = (0.299 * dr + 0.587 * dg + 0.114 * db) / 238.0
        let sat = mx > 1.0 ? chroma / mx : 0.0

        // Subtle warm cotton-paper grain
        let g1 = hash2D(x, y) - 0.5
        let g2 = hash2D(x / 3, y / 3) - 0.5
        let pGrain = (g1 * 4.0 + g2 * 3.5)
        let pR = min(255, max(0, paperR + pGrain))
        let pG = min(255, max(0, paperG + pGrain))
        let pB = min(255, max(0, paperB + pGrain))

        // Weight: 0 = pure neutral chalk/starburst -> charcoal ink; 1 = vivid oil-pastel OR soft pastel smudge halo -> pure pastel!
        let colorMask = min(1.0, max(0.0, (sat - 0.12) / 0.20)) * min(1.0, max(0.0, (chroma - 6.0) / 14.0))

        // Chalk-to-charcoal alpha (smooth gamma curve so crisp chalk strokes become crisp charcoal crayon)
        let chalkA = pow(min(1.0, max(0.0, luma * 1.12)), 0.92)
        // Smooth sunlit-gold glow in the starburst core (no harsh dark ring!)
        let coreT = min(1.0, max(0.0, (luma - 0.72) / 0.28))
        let coreGlow = (1.0 - colorMask) * (coreT * coreT * (3.0 - 2.0 * coreT))

        // 1) Charcoal layer on paper
        var cr = pR * (1.0 - chalkA) + inkR * chalkA
        var cg = pG * (1.0 - chalkA) + inkG * chalkA
        var cb = pB * (1.0 - chalkA) + inkB * chalkA

        // Blend sunlit warm-gold paper core smoothly into starburst center
        if coreGlow > 0.005 {
            cr = cr * (1.0 - coreGlow) + 255.0 * coreGlow
            cg = cg * (1.0 - coreGlow) + 246.0 * coreGlow
            cb = cb * (1.0 - coreGlow) + 212.0 * coreGlow
        }

        // 2) True pastel-wash physics on cream paper:
        // Normalize faint colored smudge to its PURE VIVID PIGMENT HUE first, then blend gently onto cream paper!
        let normScale = mx > 1.0 ? (238.0 / mx) : 0.0
        var pr = min(255.0, dr * normScale)
        var pg = min(255.0, dg * normScale)
        var pb = min(255.0, db * normScale)
        // Deepen pigment slightly (~8-12%) only where stroke is solid/dense so yellow/cyan stay rich on paper
        let dense = min(1.0, max(0.0, (mx - 65.0) / 140.0))
        pr *= (1.0 - 0.06 * dense)
        pg *= (1.0 - 0.11 * dense)
        pb *= (1.0 - 0.08 * dense)

        // Soft alpha curve so faint outer glows become airy translucent pastel smudges (ZERO muddy gray!)
        let pastelAlpha = pow(min(1.0, max(0.0, mx / 195.0)), 1.15)
        let mixPR = pR * (1.0 - pastelAlpha) + pr * pastelAlpha
        let mixPG = pG * (1.0 - pastelAlpha) + pg * pastelAlpha
        let mixPB = pB * (1.0 - pastelAlpha) + pb * pastelAlpha

        // Final blend between charcoal & oil-pastel layers
        let fr = cr * (1.0 - colorMask) + mixPR * colorMask
        let fg = cg * (1.0 - colorMask) + mixPG * colorMask
        let fb = cb * (1.0 - colorMask) + mixPB * colorMask

        out[idx]     = UInt8(min(255, max(0, fr)))
        out[idx + 1] = UInt8(min(255, max(0, fg)))
        out[idx + 2] = UInt8(min(255, max(0, fb)))
        out[idx + 3] = 255
    }
}

let outCG: CGImage = out.withUnsafeMutableBytes { ptr in
    let ctx = CGContext(
        data: ptr.baseAddress, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w * 4, space: space,
        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
    return ctx.makeImage()!
}

let dest = CGImageDestinationCreateWithURL(URL(fileURLWithPath: outPath) as CFURL, "public.jpeg" as CFString, 1, nil)!
CGImageDestinationAddImage(dest, outCG, [kCGImageDestinationLossyCompressionQuality: 0.92] as CFDictionary)
precondition(CGImageDestinationFinalize(dest))
print("Converted \(inPath) -> \(outPath)")
