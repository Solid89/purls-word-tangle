#if canImport(SwiftUI)
import SwiftUI
import PurlCore

private let wood = Color(red: 0.78, green: 0.55, blue: 0.30)

// MARK: the tutorial page (Kelly's mockup)

/// One page for every tutorial in the game: knit background, yarn and buttons at the edges, the felt card with Purl peeking over it,
/// three numbered lines and the red button. Only the words change, and every word is live text.
struct TutorialPage: View {
    let title: String
    let lines: [String]
    let go: String
    let done: () -> Void

    var body: some View {
        GeometryReader { geo in
            let k = TutorialPage.unit(geo.size)
            ZStack {
                MapKnit(screen: geo.size).ignoresSafeArea()
                edges(k, geo.size)
                card(k).frame(width: min(1540 * k, geo.size.width - 40 * k)).position(x: geo.size.width / 2, y: geo.size.height / 2 + 70 * k)
            }
        }
        .contentShape(Rectangle())
        .accessibilityElement(children: .contain).accessibilityAddTraits(.isModal)
    }

    /// Points for one pixel of the 1728 x 1440 mockup; larger on a phone held upright, so the words stay readable.
    static func unit(_ s: CGSize) -> CGFloat {
        if s.width < 600 && s.height > s.width { return min(s.width / 1130, s.height / 1900) }
        return min(s.width / 1728, s.height / 1440)
    }

    private func card(_ k: CGFloat) -> some View {
        VStack(spacing: 0) {
            Text(title).font(.system(size: 100 * k, weight: .heavy, design: .rounded)).multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true).accessibilityAddTraits(.isHeader)
            VStack(alignment: .leading, spacing: 26 * k) {
                ForEach(0..<lines.count, id: \.self) { i in line(i, k) }
            }
            .frame(maxWidth: .infinity, alignment: .leading).padding(.top, 40 * k)
            button(k).padding(.top, 50 * k)
        }
        .foregroundStyle(Ink.brown)
        .padding(.horizontal, 88 * k).padding(.top, 215 * k).padding(.bottom, 88 * k)
        .background { NineSlice(name: "p-tu-card", cap: 80, scale: 1 / (1.545 * k)).feltShadow(1.4) }
        .overlay(alignment: .top) { purl(k) }
    }

    private func purl(_ k: CGFloat) -> some View {
        ZStack {
            Pic("p-tu-cat").frame(width: 376 * k, height: 352 * k).feltShadow(0.9).offset(x: -22 * k)
            Pic("p-tu-tag")                    // her name never changes, so the tag is Kelly's picture as drawn
            .frame(width: 312 * k, height: 194 * k).feltShadow(0.9).offset(x: 311 * k, y: -17 * k)
        }
        .offset(y: -162 * k)
        .accessibilityHidden(true)
    }

    private func line(_ i: Int, _ k: CGFloat) -> some View {
        HStack(spacing: 30 * k) {
            Pic("p-tu-n\(i + 1)").frame(width: 134 * k, height: 134 * k).feltShadow(0.6).accessibilityHidden(true)
            Text(lines[i]).font(.system(size: 60 * k, weight: .semibold, design: .rounded)).fixedSize(horizontal: false, vertical: true)
        }
        .accessibilityElement(children: .combine)
    }

    private func button(_ k: CGFloat) -> some View {
        Button(action: done) {
            Pic("p-tu-btn", stretch: true) { Capsule().fill(Theme.stitch) }.aspectRatio(907.0 / 159.0, contentMode: .fit)
                .overlay {
                    Text(go).font(.system(size: 80 * k, weight: .heavy, design: .rounded)).foregroundStyle(Theme.cream)
                        .shadow(color: Color(red: 0.43, green: 0.08, blue: 0.02).opacity(0.6), radius: 1, x: 0, y: 1)
                }
        }
        .buttonStyle(SquashStyle()).feltShadow(1)
    }

    /// Yarn, pom-poms, buttons and the spool, each tied to its own edge of the screen.
    private func edges(_ k: CGFloat, _ s: CGSize) -> some View {
        ZStack(alignment: .topLeading) {
            bit("p-tu-tl", 222, 325, k, x: 111 * k, y: 162 * k)
            bit("p-tu-ball", 218, 114, k, x: s.width - 169 * k, y: 57 * k)
            bit("p-tu-violet", 37, 71, k, x: s.width - 18 * k, y: s.height * 0.2)
            bit("p-tu-patch", 53, 150, k, x: 26 * k, y: s.height * 0.47)
            bit("p-tu-pom", 62, 110, k, x: 31 * k, y: s.height * 0.81)
            bit("p-tu-orange", 85, 82, k, x: 48 * k, y: s.height - 50 * k)
            bit("p-tu-spool", 81, 109, k, x: s.width - 40 * k, y: s.height - 55 * k)
        }
        .frame(width: s.width, height: s.height).allowsHitTesting(false).accessibilityHidden(true)
    }

    private func bit(_ name: String, _ w: CGFloat, _ h: CGFloat, _ k: CGFloat, x: CGFloat, y: CGFloat) -> some View {
        Pic(name).frame(width: w * k, height: h * k).feltShadow(0.8).position(x: x, y: y)
    }
}

/// The page a world opens with the first time it is played.
struct WorldsTutorial: View {
    let world: Int
    let finish: () -> Void
    static func id(_ world: Int) -> String { world < 1 ? Seen.worldsTutorial : Seen.world(world) }
    var body: some View {
        let t = S.worldTip(max(0, world))
        TutorialPage(title: t[0], lines: Array(t[1...3]), go: t[4], done: finish)
    }
}

/// The first secret message: two pages of the same look.
struct SecretIntro: View {
    let finish: () -> Void
    @State private var page = 0
    var body: some View {
        if page == 0 {
            TutorialPage(title: S.introTitle, lines: [S.introSealed, S.introOpen, S.introHoop], go: S.tutNext) { page = 1 }
        } else {
            TutorialPage(title: S.introKey, lines: [S.keyFind, S.keyTap, S.keyFills], go: S.tutStart, done: finish)
        }
    }
}

// MARK: envelope and hoop

/// A drawn envelope: cream felt, a dashed stitch, a red button seal. The flap swings open.
struct EnvelopeShape: View {
    var open: Bool
    var body: some View {
        ArtImage(name: "secret-envelope") {
            ZStack {
                RoundedRectangle(cornerRadius: 14).fill(Theme.cream).frame(width: 190, height: 120)
                RoundedRectangle(cornerRadius: 14).inset(by: 5).stroke(Theme.stitch, style: StrokeStyle(lineWidth: 2, dash: [6, 4])).frame(width: 190, height: 120)
                Triangle().fill(Theme.cream.opacity(1)).rotationEffect(.degrees(180)).frame(width: 190, height: 62)
                    .overlay(Triangle().stroke(Theme.stitch, style: StrokeStyle(lineWidth: 2, dash: [6, 4])).rotationEffect(.degrees(180)))
                    .rotation3DEffect(.degrees(open ? 170 : 0), axis: (x: 1, y: 0, z: 0), anchor: .top)
                    .offset(y: -29)
                Circle().fill(Theme.stitch).frame(width: 32, height: 32).overlay(Image(systemName: "xmark").font(.system(size: 14, weight: .bold)).foregroundStyle(Theme.cream))
                    .offset(y: open ? -70 : 2).opacity(open ? 0 : 1)
            }
        }
        .frame(width: 200, height: 140)
    }
}

/// An embroidery hoop: a wooden ring round plain cloth, with a brass screw at the top.
struct HoopShape<Content: View>: View {
    var size: CGFloat = 150
    @ViewBuilder var content: Content
    var body: some View {
        ArtImage(name: "hoop-blank") {
            ZStack {
                Circle().fill(Theme.cream)
                Circle().stroke(wood, lineWidth: size * 0.07)
                RoundedRectangle(cornerRadius: 3).fill(Theme.gold).frame(width: size * 0.16, height: size * 0.07).offset(y: -size / 2)
            }
        }
        .frame(width: size, height: size)
        .overlay { content }
    }
}

// MARK: Hang it up (storyboard: Hang It Up Ceremony)

/// The celebration for a finished secret message: the hoop shows the phrase, Purl lifts it, it hangs on the wall
/// with the others from its world, buttons burst out. A tap skips to the end; Reduce Motion goes straight there.
struct HangItUp: View {
    let model: SecretModel
    let done: () -> Void
    @Environment(AppModel.self) private var app
    @Environment(\.accessibilityReduceMotion) private var still
    @Namespace private var ns
    @State private var stage = 0
    @State private var burst = false

    private var phrase: [String] { model.puzzle.m.message.display }
    private var world: Int { model.puzzle.m.message.world }
    private var mine: Int { model.index % 10 }

    var body: some View {
        ZStack {
            Theme.deepTeal.ignoresSafeArea()
            VStack(spacing: 18) {
                Text(S.hangCaptions[min(stage, 3)]).font(.system(.title3, design: .rounded, weight: .heavy)).foregroundStyle(Theme.cream).frame(minHeight: 28)
                if stage < 2 { bigHoop.matchedGeometryEffect(id: "hoop", in: ns) } else { wall }
                PurlStandIn().scaleEffect(0.8).offset(y: stage == 1 ? -14 : 0).frame(height: 90)
                if stage >= 3 {
                    Pic("rope-knot").frame(width: 48, height: 48).accessibilityHidden(true)           // tied off: the message is hung
                        .transition(.scale)
                    if let a = model.award { Text(S.earned(a.buttons)).font(.system(.title2, design: .rounded, weight: .heavy)).foregroundStyle(Theme.gold) }
                    HStack(spacing: 6) { ForEach(0..<4, id: \.self) { i in StarPic(on: i < (model.award?.stars ?? model.puzzle.shone), size: 34) } }
                        .accessibilityLabel(S.starsOf(model.award?.stars ?? model.puzzle.shone))
                    Button(S.msgDone, action: done).buttonStyle(.borderedProminent).controlSize(.large)
                } else {
                    Button(S.skip) { finishNow() }.buttonStyle(.bordered).tint(Theme.cream)
                }
            }
            .padding(20)
            if burst { Burst() }
        }
        .contentShape(Rectangle()).onTapGesture { if stage < 3 { finishNow() } }
        .task { await play() }
    }

    func play() async {
        if still { finishNow(); return }
        for next in 1...3 {
            try? await Task.sleep(nanoseconds: 1_500_000_000)
            if stage >= next { return }
            withAnimation(.spring(duration: 0.8)) { stage = next }
            if next == 3 { burst = true }
        }
    }

    func finishNow() { withAnimation(still ? nil : .spring(duration: 0.5)) { stage = 3 }; burst = !still }

    var bigHoop: some View {
        HoopShape(size: 250) {
            VStack(spacing: 4) { ForEach(Array(phrase.enumerated()), id: \.offset) { _, l in Text(l).font(.system(size: 20, weight: .semibold, design: .serif)).foregroundStyle(Theme.ink) } }
                .multilineTextAlignment(.center).padding(40)
        }
        .rotationEffect(.degrees(stage == 1 ? -6 : 0)).offset(y: stage == 1 ? -16 : 0)
        .accessibilityLabel(phrase.joined(separator: " "))
    }

    /// The world's wall: ten hoops, the ones already hung filled in, the new one landing in its slot.
    var wall: some View {
        let read = app.profile.messages
        return LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 5), spacing: 12) {
            ForEach(0..<10, id: \.self) { k in
                let hung = read[world * 10 + k] > 0
                if k == mine {
                    HoopShape(size: 56) { Text("\(k + 1)").font(.system(.headline, design: .rounded, weight: .heavy)).foregroundStyle(Theme.ink) }
                        .matchedGeometryEffect(id: "hoop", in: ns).scaleEffect(stage >= 3 ? 1.15 : 1)
                } else if hung {
                    HoopShape(size: 56) { Text("\(k + 1)").font(.system(.headline, design: .rounded, weight: .heavy)).foregroundStyle(Theme.ink) }
                } else {
                    Circle().stroke(Theme.cream.opacity(0.5), style: StrokeStyle(lineWidth: 2, dash: [4, 4])).frame(width: 56, height: 56)
                }
            }
        }
        .padding(.horizontal, 6)
        .accessibilityElement(children: .ignore).accessibilityLabel(S.hangWall)
    }
}

/// Little buttons that fly outward once.
struct Burst: View {
    @State private var go = false
    var body: some View {
        ZStack {
            ForEach(0..<14, id: \.self) { i in
                let a = Double(i) / 14 * 2 * Double.pi
                Circle().fill(i % 2 == 0 ? Theme.stitch : Theme.gold).frame(width: 18, height: 18)
                    .overlay(Image(systemName: "star.fill").font(.system(size: 9)).foregroundStyle(Theme.cream))
                    .offset(x: go ? CGFloat(cos(a)) * 150 : 0, y: go ? CGFloat(sin(a)) * 150 - 40 : -40).opacity(go ? 0 : 1)
            }
        }
        .allowsHitTesting(false).onAppear { withAnimation(.easeOut(duration: 1.1)) { go = true } }
        .accessibilityHidden(true)
    }
}

// MARK: policies, in full

/// The full privacy and purchase text, shown on screen. The wording comes from POLICIES.md (see tools/sync-policies.py).
struct PoliciesCard: View {
    private var lines: [String] {
        guard let url = Bundle.module.url(forResource: "Policies", withExtension: "md"), let text = try? String(contentsOf: url, encoding: .utf8) else { return [] }
        return text.components(separatedBy: "\n")
    }
    var body: some View {
        StitchedCard {
            VStack(alignment: .leading, spacing: 8) {
                ForEach(Array(lines.enumerated()), id: \.offset) { _, l in row(l) }
            }
            .frame(maxWidth: .infinity, alignment: .leading).foregroundStyle(Theme.ink)
        }
    }

    @ViewBuilder func row(_ l: String) -> some View {
        if l.hasPrefix("## ") { Text(String(l.dropFirst(3))).font(.system(.headline, design: .rounded, weight: .heavy)).padding(.top, 6).accessibilityAddTraits(.isHeader) }
        else if l.hasPrefix("# ") { Text(String(l.dropFirst(2))).font(.system(.title3, design: .rounded, weight: .heavy)).accessibilityAddTraits(.isHeader) }
        else if l.hasPrefix("- ") { Text(md(String(l.dropFirst(2)))).font(.system(.subheadline, design: .rounded)) }
        else if !l.trimmingCharacters(in: .whitespaces).isEmpty { Text(md(l)).font(.system(.subheadline, design: .rounded)) }
    }

    func md(_ s: String) -> AttributedString { (try? AttributedString(markdown: s)) ?? AttributedString(s) }
}
#endif
