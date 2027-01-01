#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// A picture whose corners keep their size while the middle stretches (the stitched felt cards).
/// `cap` is the corner size in the picture's own pixels; `scale` is how many picture pixels make one point on screen.
struct NineSlice: View {
    let name: String
    let cap: CGFloat
    var capLeft: CGFloat? = nil          // a wider left cap, for art with a picture baked into one end
    var scale: CGFloat = 3
    var body: some View {
        #if canImport(ImageIO)
        if let cg = PicCache.image(name) {
            let insets = EdgeInsets(top: cap / scale, leading: (capLeft ?? cap) / scale, bottom: cap / scale, trailing: cap / scale)
            Image(decorative: cg, scale: scale).resizable(capInsets: insets, resizingMode: .stretch)
        } else { RoundedRectangle(cornerRadius: 14).fill(Theme.cream) }
        #else
        RoundedRectangle(cornerRadius: 14).fill(Theme.cream)
        #endif
    }
}

/// Each world has its own colours: the same felt pieces, dyed (wood green, candy pink, clay brown, ice blue, brass purple).
/// The first world keeps Kelly's teal and coral.
enum Felt {
    static let keys = ["wool", "wood", "candy", "clay", "ice", "brass"]
    private static let parts = ["p-board": "board", "p-bar": "bar", "p-card": "card", "m-strip": "rib", "m-bar": "nav"]
    static func art(_ name: String, _ w: Int) -> String {
        guard w > 0, w < keys.count, let part = parts[name] else { return name }
        return "p-w-\(keys[w])-\(part)"
    }
    /// Kelly's felt things, a set for each world: four at a time, and another four every ten levels, until all have been seen.
    private static let counts = [11, 8, 6, 9, 10, 9]
    static func things(_ w: Int, level: Int) -> [String] {
        guard keys.indices.contains(w) else { return [] }
        return (0..<4).map { "p-w-\(keys[w])-t\((level / 10 * 4 + $0) % counts[w])" }
    }
    static func knit(_ w: Int) -> String { w > 0 && w < keys.count ? "m-knit-w\(w)" : "m-knit-big" }
}

private struct FeltWorldKey: EnvironmentKey { static let defaultValue = 0 }
extension EnvironmentValues {
    /// The world whose colours the felt pieces wear.
    var feltWorld: Int { get { self[FeltWorldKey.self] } set { self[FeltWorldKey.self] = newValue } }
}

/// The dark felt ink the lettering uses on cream.
enum Ink {
    static let brown = Color(red: 0.36, green: 0.16, blue: 0.08)
    static let orange = Color(red: 0.99, green: 0.62, blue: 0.16)
}

/// The top-left card: the world, the level and its stars (live text on Kelly's stitched card).
struct LevelHeaderCard: View {
    let title: String, sub: String, stars: Int?
    var big = false
    var body: some View {
        ZStack {
            NineSlice(name: "p-hdr", cap: 34, scale: big ? 2.6 : 3.4)
            VStack(spacing: big ? 4 : 1) {
                Text(title).font(.system(size: big ? 30 : 17, weight: .heavy, design: .rounded)).foregroundStyle(Ink.brown).lineLimit(1).minimumScaleFactor(0.6)
                HStack(spacing: big ? 8 : 4) {
                    Text(sub).font(.system(size: big ? 20 : 12, weight: .bold, design: .rounded)).foregroundStyle(Ink.brown.opacity(0.75)).lineLimit(1).minimumScaleFactor(0.6)
                    if let stars { ForEach(0..<3, id: \.self) { StarPic(on: $0 < stars, size: big ? 26 : 15) } }
                }
            }
            .padding(.horizontal, big ? 22 : 12).padding(.vertical, big ? 10 : 5)
        }
        .feltShadow(big ? 1.4 : 0.8)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(title), \(sub)" + (stars.map { ", \(S.starsOf($0))" } ?? ""))
    }
}

/// The top-right card: the button balance.
struct BalanceCard: View {
    let count: Int
    var big = false
    var body: some View {
        ZStack {
            NineSlice(name: "p-cnt", cap: 34, scale: big ? 2.6 : 3.4)
            HStack(spacing: big ? 10 : 6) {
                Pic("p-coin") { Image(systemName: "circle.grid.2x2.fill").foregroundStyle(Theme.gold) }.frame(width: big ? 40 : 26, height: big ? 40 : 26)
                Text("\(count)").font(.system(size: big ? 32 : 20, weight: .heavy, design: .rounded)).foregroundStyle(Ink.brown)
            }
            .padding(.horizontal, big ? 20 : 12)
        }
        .feltShadow(big ? 1.4 : 0.8)
        .accessibilityElement(children: .ignore).accessibilityLabel("\(S.buttons) \(count)")
    }
}

/// The round count on a tool button: a cream ring, a red button and a dashed stitch, with the number live.
struct FeltBadge: View {
    let count: Int
    var size: CGFloat = 26
    var body: some View {
        ZStack {
            Circle().fill(Color(red: 0.99, green: 0.92, blue: 0.78))
            Circle().fill(Color(red: 0.86, green: 0.22, blue: 0.16)).padding(size * 0.1)
            Circle().stroke(Color(red: 0.99, green: 0.92, blue: 0.78).opacity(0.9), style: StrokeStyle(lineWidth: size * 0.05, dash: [size * 0.1, size * 0.08])).padding(size * 0.17)
            Text("\(count)").font(.system(size: size * 0.5, weight: .heavy, design: .rounded)).foregroundStyle(Color(red: 0.99, green: 0.95, blue: 0.85))
        }
        .frame(width: size, height: size).feltShadow(size / 60)
    }
}

/// A tool button: Kelly's orange-edged felt card with the picture on it, and how many are left.
struct ToolCard: View {
    let title: String, icon: String, symbol: String, badge: Int?
    var width: CGFloat = 92
    let action: () -> Void
    @Environment(\.feltWorld) private var world
    var body: some View {
        Button(action: action) {
            ZStack {
                Pic(Felt.art("p-card", world), stretch: true).frame(width: width, height: width * 279 / 331)
                Pic(icon) { Image(systemName: symbol).font(.system(size: width * 0.3, weight: .bold)).foregroundStyle(Ink.brown) }
                    .frame(width: width * 0.4, height: width * 0.4).feltShadow(width / 160, strength: 0.7)
            }
            .feltShadow(width / 90)
            .overlay(alignment: .topTrailing) { if let badge { FeltBadge(count: badge, size: width * 0.32).offset(x: width * 0.09, y: -width * 0.09) } }
            .frame(width: width * 1.08, height: width * 279 / 331 + width * 0.09, alignment: .bottomLeading)
        }
        .buttonStyle(SquashStyle(quiet: false)).accessibilityLabel(badge.map { "\(title), \($0)" } ?? title)
    }
}

/// The bonus word's tray under the board: the star, the bonus squares, and what the bonus word pays.
struct BonusTray: View {
    let play: PlayModel
    let layout: BoardLayout
    var body: some View {
        let n = play.model.n
        let len = play.model.rows[n].count
        let room = layout.width - layout.tile * 1.9
        let sq = min(layout.tile, room / CGFloat(len) - layout.gap)
        ZStack {
            NineSlice(name: Felt.art("p-bar", play.session.world), cap: 36, scale: 2.6).feltShadow(1.2)
            Pic("p-bigstar").frame(width: layout.tile * 0.8, height: layout.tile * 0.8).feltShadow(0.7)
                .frame(maxWidth: .infinity, alignment: .leading).padding(.leading, 16).accessibilityHidden(true)
            HStack(spacing: layout.gap) {
                ForEach(0..<len, id: \.self) { i in TileView(play: play, cell: Cell(n, i), size: sq) }
            }
            Group {
                if play.puzzle.ok(n) { Pic("p-i-check").frame(width: layout.tile * 0.72, height: layout.tile * 0.72).feltShadow(0.5).transition(.scale) }
                else {
                    VStack(spacing: 0) {
                        Pic("p-coin").frame(width: layout.tile * 0.4, height: layout.tile * 0.4).feltShadow(0.5)
                        Text("+\(len * Pay.earlyBonusLetter)").font(.system(size: max(13, layout.tile * 0.34), weight: .heavy, design: .rounded))
                            .foregroundStyle(Color(red: 0.85, green: 0.28, blue: 0.17))
                    }
                }
            }
            .animation(.spring(response: 0.35, dampingFraction: 0.5), value: play.puzzle.ok(n))
            .frame(maxWidth: .infinity, alignment: .trailing).padding(.trailing, 16)
        }
        .frame(height: layout.tile * 1.35 + 14)
        .accessibilityElement(children: .contain)
    }
}

/// The small felt button the Secret Messages screen still uses (Hint, Check, Undo, Erase).
struct ActionButton: View {
    let title: String, symbol: String, badge: Int?
    var art: String? = nil
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            VStack(spacing: 2) {
                if let art, PicCache.has(art) { Pic(art).frame(width: 40, height: 40) }
                else { Image(systemName: symbol).font(.system(size: 22, weight: .bold)) }
                Text(title).font(.system(.caption, design: .rounded, weight: .heavy))
            }
            .frame(maxWidth: .infinity, minHeight: 52)
            .background(RoundedRectangle(cornerRadius: 14).fill(art != nil && PicCache.has(art!) ? Color.clear : Theme.cream))
            .overlay(alignment: .topTrailing) {
                if let badge { Text("\(badge)").font(.system(size: 12, weight: .heavy, design: .rounded)).foregroundStyle(.white)
                    .padding(.horizontal, 6).padding(.vertical, 2).background(Capsule().fill(Theme.stitch)).offset(x: 4, y: -4) }
            }
            .foregroundStyle(Theme.ink)
        }
        .buttonStyle(SquashStyle(quiet: false)).accessibilityLabel(badge.map { "\(title), \($0)" } ?? title)
    }
}
#endif
