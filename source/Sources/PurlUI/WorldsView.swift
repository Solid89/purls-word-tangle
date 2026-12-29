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
        .navigationTitle(S.worlds)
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
                        Text(open ? "\(S.starsOf(app.profile.stars(world: w.index)))  ·  \(app.profile.prog[w.index])/20"
                                  : S.finishToOpen(10, content.worlds[max(0, w.index - 1)].name))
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

/// A world's twenty levels plus its two star levels.
struct LevelPathView: View {
    @Environment(AppModel.self) private var app
    let world: Int
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 10), count: 4)

    var body: some View {
        let name = Content.shared.worlds[world].name
        ZStack {
            Theme.teal.ignoresSafeArea()
            ScrollView {
                LazyVGrid(columns: columns, spacing: 10) {
                    ForEach(0..<Profile.levelsPerWorld, id: \.self) { lv in cell(lv) }
                }
                .padding(16)
            }
        }
        .navigationTitle(name)
    }

    func cell(_ lv: Int) -> some View {
        let p = app.profile
        let can = p.canPlay(world: world, level: lv)
        let stars = p.rate[world][lv]
        let done = stars > 0
        return Button { if can { app.go(.play(world, lv)) } } label: {
            StitchedCard(fill: can ? Theme.cream : Theme.deepTeal, radius: 16) {
                VStack(spacing: 4) {
                    if can {
                        Text("\(lv + 1)").font(.system(.title2, design: .rounded, weight: .heavy))
                        HStack(spacing: 2) {
                            ForEach(0..<3, id: \.self) { i in Image(systemName: i < min(stars, 3) ? "star.fill" : "star").font(.system(size: 10)) }
                        }
                    } else {
                        Image(systemName: "lock.fill").font(.title2)
                        Text(lv < Profile.pathLevels ? "\(lv + 1)" : "\(Profile.starsNeeded[lv - Profile.pathLevels])★")
                            .font(.system(.caption, design: .rounded, weight: .bold))
                    }
                }
                .frame(maxWidth: .infinity, minHeight: 54)
                .foregroundStyle(can ? Theme.ink : Theme.cream)
            }
            .overlay(alignment: .topTrailing) { if done { Image(systemName: "checkmark.seal.fill").foregroundStyle(Theme.stitch).padding(6) } }
        }
        .buttonStyle(SquashStyle())
        .disabled(!can)
        .accessibilityLabel(can ? "\(S.level(lv + 1)), \(S.starsOf(min(stars, 3)))" : "\(S.level(lv + 1)), \(S.locked)")
    }
}
#endif
