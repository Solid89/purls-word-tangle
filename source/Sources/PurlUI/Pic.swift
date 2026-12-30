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

/// A round felt button from Kelly's nav set (icon only; the label is for VoiceOver). Falls back to a plain symbol if the art is missing.
struct RoundNav: View {
    let art: String, symbol: String, label: String
    var size: CGFloat = 50
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            Pic(art) { Image(systemName: symbol).font(.system(size: size * 0.5, weight: .bold)).foregroundStyle(Theme.cream) }
                .frame(width: size, height: size)
        }
        .buttonStyle(SquashStyle()).accessibilityLabel(label)
    }
}

/// The cream title placard with its leaf sprigs; the words are live text. A badge (house, globe) sits on its top edge if given.
struct TitlePlacard: View {
    let title: String
    var badge: String? = nil
    var body: some View {
        Text(title).font(.system(.title3, design: .rounded, weight: .heavy)).foregroundStyle(Theme.ink)
            .lineLimit(1).minimumScaleFactor(0.7).padding(.horizontal, 44)
            .frame(maxWidth: .infinity, minHeight: badge == nil ? 56 : 84, alignment: badge == nil ? .center : .bottom)
            .padding(.bottom, badge == nil ? 0 : 10)
            .background(Pic("title-placard", stretch: true) { Capsule().fill(Theme.cream) })
            .overlay(alignment: .top) {
                if let badge { Pic(badge).frame(width: 64, height: 64).offset(y: -26).accessibilityHidden(true) }
            }
            .padding(.top, badge == nil ? 0 : 26)
            .accessibilityAddTraits(.isHeader)
    }
}

/// The red round Home button (a white house on red felt, like the gear). Drawn here until the artwork arrives.
struct RedHomeButton: View {
    var size: CGFloat = 44
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            ZStack {
                Circle().fill(Color(red: 0.80, green: 0.13, blue: 0.16))
                Circle().stroke(Theme.cream, style: StrokeStyle(lineWidth: 1.5, dash: [4, 3])).padding(4)
                Image(systemName: "house.fill").font(.system(size: size * 0.42, weight: .bold)).foregroundStyle(Theme.cream)
            }
            .frame(width: size, height: size)
        }
        .buttonStyle(SquashStyle()).accessibilityLabel(S.home)
    }
}
#endif
