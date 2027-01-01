#if canImport(SwiftUI) && canImport(ImageIO)
import SwiftUI
import ImageIO

/// Kelly's twisted-yarn rope art (eight colours), drawn along a path. Used for the bold thread when a level
/// has up to three rows; longer levels keep the thinner stitched thread so the board stays readable.
enum RopeArt {
    static let names = ["red", "teal", "purple", "gold", "pink", "green", "blue", "orange"]
    /// Which colour the first, second, third... group of matching letters gets: gold, then teal, as in the mockup.
    static let order = [3, 1, 0, 2, 6, 5, 4, 7]
    @MainActor private static var cache: [String: CGImage] = [:]
    @MainActor static func image(_ hue: Int) -> CGImage? {
        let name = names[hue % names.count]
        if let c = cache[name] { return c }
        guard let url = Bundle.module.url(forResource: "rope-" + name, withExtension: "png"),
              let src = CGImageSourceCreateWithURL(url as CFURL, nil), let img = CGImageSourceCreateImageAtIndex(src, 0, nil) else { return nil }
        cache[name] = img
        return img
    }
}

/// The rope along `path`, from its start to `upTo` (0...1). The picture is cut into thin strips laid along the curve,
/// so it bends with it and repeats if the path is longer than one picture.
struct RopeStroke: View {
    let path: Path, hue: Int, upTo: CGFloat, width: CGFloat

    var body: some View {
        Canvas { ctx, _ in
            guard upTo > 0, let cg = RopeArt.image(hue) else { return }
            let img = ctx.resolve(Image(decorative: cg, scale: 1))
            let sw = CGFloat(cg.width), sh = CGFloat(cg.height), k = width / sw   // points per source pixel
            let steps = 48
            var pts: [CGPoint] = []
            for s in 0...steps { pts.append(path.trimmedPath(from: 0, to: max(0.0001, upTo * CGFloat(s) / CGFloat(steps))).currentPoint ?? .zero) }
            var dist: CGFloat = 0
            for s in 1...steps {
                let a = pts[s - 1], b = pts[s]
                let len = hypot(b.x - a.x, b.y - a.y); if len < 0.1 { continue }
                let ang = atan2(b.y - a.y, b.x - a.x) - .pi / 2          // the rope picture points down its own y axis
                let row = (dist / k).truncatingRemainder(dividingBy: sh)
                var c = ctx
                c.translateBy(x: a.x, y: a.y); c.rotate(by: .radians(ang))
                c.clip(to: Path(CGRect(x: -width / 2, y: 0, width: width, height: len + 0.6)))
                c.draw(img, in: CGRect(x: -width / 2, y: -row * k, width: width, height: sh * k))
                if row * k + len > sh * k { c.draw(img, in: CGRect(x: -width / 2, y: sh * k - row * k, width: width, height: sh * k)) }   // wrap
                dist += len
            }
        }
    }
}
#endif
