#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// The seven worlds. Locked worlds stay visible from the start, with what it takes to open them.
struct WorldsView: View {
    @Environment(AppModel.self) private var app
    private let content = Content.shared

    var body: some View {
        ZStack {
            Theme.teal.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(content.worlds, id: \.index) { w in row(w) }
                }
                .padding(16)
            }
        }
        .purlScreen(S.worlds)
    }

    func row(_ w: World) -> some View {
        let open = app.profile.isOpen(world: w.index)
        return Button { if open { app.go(.world(w.index)) } } label: {
            StitchedCard(fill: open ? Theme.cream : Theme.deepTeal) {
                HStack(spacing: 14) {
                    Image(systemName: open ? "circle.hexagongrid.fill" : "lock.fill")   // lock is a shape, not just a colour
                        .font(.system(size: 28, weight: .bold)).foregroundStyle(open ? Theme.stitch : Theme.cream)
                        .frame(width: 44)
                    VStack(alignment: .leading, spacing: 3) {
                        Text(w.name).font(.system(.title3, design: .rounded, weight: .heavy))
                        Text(open ? "\(S.starsOf(app.profile.stars(world: w.index)))  ·  \(app.profile.prog[w.index])/\(Profile.levels(in: w.index))"
                                  : w.index >= Profile.released ? S.comingSoon : S.finishToOpen(Profile.pathLevels, content.worlds[max(0, w.index - 1)].name))
                            .font(.system(.footnote, design: .rounded, weight: .semibold))
                    }
                    Spacer()
                    if open { Image(systemName: "chevron.right").font(.headline) }
                }
                .foregroundStyle(open ? Theme.ink : Theme.cream)
            }
        }
        .buttonStyle(SquashStyle())
        .disabled(!open)
        .accessibilityLabel(open ? w.name : "\(w.name), \(S.locked)")
    }
}

/// A world's levels.
struct LevelPathView: View {
    @Environment(AppModel.self) private var app
    let world: Int
    let flat: Bool                      // draw without the scroll view, for the Mac render test
    init(world: Int, flat: Bool = false) { self.world = world; self.flat = flat }
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 10), count: 4)

    var body: some View {
        let name = Content.shared.worlds[world].name
        ZStack {
            Theme.teal.ignoresSafeArea()
            if flat { grid } else { ScrollView { grid } }
        }
        .purlScreen(name)
    }

    /// The level stops, apart from their scroll view (so the Mac render test can draw them).
    var grid: some View {
        LazyVGrid(columns: columns, spacing: 10) {
            ForEach(0..<Profile.levels(in: world), id: \.self) { lv in cell(lv) }
        }
        .padding(16)
    }

    func cell(_ lv: Int) -> some View {
        let p = app.profile
        let can = p.canPlay(world: world, level: lv)
        let stars = p.rate[world][lv]
        return Button { if can { app.go(.play(world, lv)) } } label: {
            node(lv, can: can, stars: stars)
        }
        .buttonStyle(SquashStyle())
        .disabled(!can)
        .accessibilityLabel("\(S.level(Profile.number(world: world, level: lv))), " + (can ? S.starsOf(min(stars, 3)) : S.locked))
    }

    /// One stop on the level path, drawn with Kelly's felt node art. The kind is clear from the picture's shape,
    /// not only its colour: a plain coin to play, a star when done, a padlock when closed.
    func node(_ lv: Int, can: Bool, stars: Int) -> some View {
        let number = "\(Profile.number(world: world, level: lv))"
        let art = !can ? "node-locked" : stars > 0 ? "node-done" : "node-current"
        return VStack(spacing: 2) {
            Pic(art) { StitchedCard(fill: can ? Theme.cream : Theme.deepTeal, radius: 16) { Color.clear } }
                .frame(width: 56, height: 56)
                .overlay { if art == "node-current" { Text(number).font(.system(.title2, design: .rounded, weight: .heavy)).lineLimit(1).minimumScaleFactor(0.5).frame(maxWidth: 42).foregroundStyle(Theme.ink) } }
            if can {
                if art != "node-current" { Text(number).font(.system(.caption, design: .rounded, weight: .heavy)) }
                HStack(spacing: 2) { ForEach(0..<3, id: \.self) { i in StarPic(on: i < min(stars, 3), size: 14) } }
            } else {
                Text(number).font(.system(.caption, design: .rounded, weight: .bold))
            }
        }
        .frame(maxWidth: .infinity, minHeight: 88)
        .foregroundStyle(Theme.cream)
        .shadow(color: Theme.ink, radius: 1.5, x: 0, y: 1)
    }
}
#endif
