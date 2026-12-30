#if canImport(SwiftUI)
import SwiftUI
#if canImport(ImageIO)
import ImageIO
#endif

/// Kelly & Drizzle's artwork shipped inside the package (transparent PNGs). `Pic("name")` draws it scaled to fit;
/// if a file is ever missing, or on a platform without ImageIO, the `fallback` is drawn instead, so nothing is blank.
struct Pic<Fallback: View>: View {
    let name: String
    var stretch = false          // fill the frame instead of keeping the picture's proportions (backgrounds)
    @ViewBuilder var fallback: Fallback
    init(_ name: String, stretch: Bool = false, @ViewBuilder fallback: () -> Fallback) {
        self.name = name; self.stretch = stretch; self.fallback = fallback()
    }
    var body: some View {
        #if canImport(ImageIO)
        if let cg = PicCache.image(name) {
            if stretch { Image(decorative: cg, scale: 1).resizable() } else { Image(decorative: cg, scale: 1).resizable().scaledToFit() }
        } else { fallback }
        #else
        fallback
        #endif
    }
}

extension Pic where Fallback == EmptyView {
    init(_ name: String, stretch: Bool = false) { self.name = name; self.stretch = stretch; self.fallback = EmptyView() }
}

#if canImport(ImageIO)
@MainActor enum PicCache {
    private static var cache: [String: CGImage] = [:]
    static func image(_ name: String) -> CGImage? {
        if let c = cache[name] { return c }
        guard let url = Bundle.module.url(forResource: name, withExtension: "png"),
              let src = CGImageSourceCreateWithURL(url as CFURL, nil), let img = CGImageSourceCreateImageAtIndex(src, 0, nil) else { return nil }
        cache[name] = img
        return img
    }
    static func has(_ name: String) -> Bool { image(name) != nil }
}
#else
@MainActor enum PicCache { static func has(_ name: String) -> Bool { false } }
#endif

/// A star from Kelly's set: full when earned, hollow when not. Shape differs as well as fill.
struct StarPic: View {
    let on: Bool, size: CGFloat
    var body: some View {
        Pic(on ? "star-full" : "star-empty") { Image(systemName: on ? "star.fill" : "star").font(.system(size: size * 0.8)).foregroundStyle(Theme.gold) }
            .frame(width: size, height: size)
    }
}

/// The buttons balance: Kelly's yellow button beside the number. The label always names it for VoiceOver.
struct ButtonsBalance: View {
    let count: Int
    var body: some View {
        HStack(spacing: 5) {
            Pic("button-coin") { Image(systemName: "circle.grid.2x2.fill").foregroundStyle(Theme.gold) }.frame(width: 24, height: 24)
            Text("\(count)").font(.system(.headline, design: .rounded, weight: .heavy))
        }
        .frame(minWidth: 70)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(S.buttons) \(count)")
    }
}
#endif
