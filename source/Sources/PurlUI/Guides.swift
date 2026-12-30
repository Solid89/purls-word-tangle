#if canImport(SwiftUI)
import SwiftUI
import PurlCore

// MARK: shared bits

/// A dark dim behind a guide card. Never pale: the hard rule is no whitish wash over artwork.
private struct Dim: View { var body: some View { Color.black.opacity(0.5).ignoresSafeArea() } }

private let wood = Color(red: 0.78, green: 0.55, blue: 0.30)

/// A little tile: cream, dashed stitching, a letter and maybe an icon under it.
struct MiniTile: View {
    var letter: String = ""
    var icon: String? = nil
    var size: CGFloat = 54
    var lit = false
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.2).fill(lit ? Theme.gold : Theme.cream)
            RoundedRectangle(cornerRadius: size * 0.2).inset(by: 3).stroke(Theme.stitch.opacity(0.8), style: StrokeStyle(lineWidth: 1.5, dash: [4, 3]))
            VStack(spacing: 0) {
                Text(letter).font(.system(size: size * 0.5, weight: .heavy, design: .rounded)).foregroundStyle(Theme.ink)
                if let icon { Image(systemName: KeyIcon.system(icon)).font(.system(size: size * 0.28, weight: .bold)).foregroundStyle(Theme.stitch) }
            }
        }
        .frame(width: size, height: size)
    }
}

/// The card every guide sits on: a picture area, a caption, and always a way to skip.
private struct GuideCard<Demo: View>: View {
    let caption: String
    let step: Int, of: Int
    let last: Bool
    let next: () -> Void
    let skip: () -> Void
    @ViewBuilder var demo: Demo

    var body: some View {
        ZStack {
            Dim()
            StitchedCard(radius: 28) {
                VStack(spacing: 14) {
                    demo.frame(height: 230).frame(maxWidth: .infinity)
                    Text(caption).font(.system(.title3, design: .rounded, weight: .heavy)).multilineTextAlignment(.center)
                    HStack(spacing: 6) {
                        ForEach(0..<of, id: \.self) { i in Circle().fill(i == step ? Theme.stitch : Theme.ink.opacity(0.25)).frame(width: 8, height: 8) }
                    }
                    .accessibilityHidden(true)
                    HStack {
                        Button(S.skip, action: skip).buttonStyle(.bordered)
                        Button(last ? S.gotIt : S.next, action: next).buttonStyle(.borderedProminent)
                    }
                }
                .foregroundStyle(Theme.ink).padding(.horizontal, 6)
            }
            .padding(28)
        }
        .accessibilityElement(children: .contain)
    }
}

// MARK: Worlds tutorial (3 steps, from the approved storyboard)

struct WorldsTutorial: View {
    let finish: () -> Void
    @State private var step = 0
    @Environment(\.accessibilityReduceMotion) private var still

    var body: some View {
        GuideCard(caption: [S.tutClue, S.tutYarn, S.tutFill][step], step: step, of: 3, last: step == 2,
                  next: { if step == 2 { finish() } else { withAnimation(still ? nil : .spring) { step += 1 } } }, skip: finish) {
            VStack(spacing: 8) {
                Text(S.tutPets).font(.system(.headline, design: .rounded, weight: .heavy)).padding(.horizontal, 16).padding(.vertical, 4)
                    .background(Capsule().fill(Theme.stitch)).foregroundStyle(.white)
                board
            }
        }
    }

    /// The bonus word on its purple plaque, with stars either side.
    var bonus: some View {
        HStack(spacing: 6) {
            Image(systemName: "star.fill").foregroundStyle(Theme.gold)
            ForEach(Array("BAT"), id: \.self) { MiniTile(letter: String($0), size: 38, lit: true) }
            Image(systemName: "star.fill").foregroundStyle(Theme.gold)
        }
        .padding(.horizontal, 10).padding(.vertical, 6)
        .background(Capsule().fill(Color(red: 0.55, green: 0.38, blue: 0.70)))
        .accessibilityElement(children: .ignore).accessibilityLabel(S.bonusWord + ": BAT")
    }

    var board: some View {
        let mid = step == 0 ? "" : "A"
        return ZStack {
            VStack(spacing: 14) {
                HStack(spacing: 8) { MiniTile(letter: "C"); MiniTile(letter: step == 2 ? "A" : mid, lit: step > 0); MiniTile(letter: "T") }
                HStack(spacing: 8) { MiniTile(letter: "R"); MiniTile(letter: step == 2 ? "A" : mid, lit: step > 0); MiniTile(letter: "T") }
                if step == 2 { bonus }    // BAT, not CAT: CAT is already a word in the puzzle above it
            }
            if step >= 1 {   // the yarn that joins the two matching squares
                Capsule().fill(Theme.gold).frame(width: 7, height: 38).overlay(Capsule().stroke(Theme.stitch, style: StrokeStyle(lineWidth: 1.5, dash: [4, 3])))
            }
        }
    }
}

// MARK: Envelope + icon-key intro (storyboards: Envelope Opening, Icon Key Tutorial)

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

struct SecretIntro: View {
    let finish: () -> Void
    @State private var step = 0
    @Environment(\.accessibilityReduceMotion) private var still
    private let total = 7

    var body: some View {
        GuideCard(caption: caption, step: step, of: total, last: step == total - 1,
                  next: { if step == total - 1 { finish() } else { withAnimation(still ? nil : .spring(duration: 0.6)) { step += 1 } } }, skip: finish) { demo }
    }

    var caption: String { [S.introSealed, S.introOpen, S.introHoop, S.introKey, S.keyFind, S.keyTap, S.keyFills][step] }

    @ViewBuilder var demo: some View {
        switch step {
        case 0: EnvelopeShape(open: false)
        case 1: EnvelopeShape(open: true).overlay(HoopShape(size: 90) { EmptyView() }.offset(y: -4).opacity(0.95))
        case 2: HoopShape(size: 170) { EmptyView() }
        case 3: HoopShape(size: 190) { keyRow }
        case 4: VStack(spacing: 10) { MiniTile(letter: "", size: 64); Image(systemName: KeyIcon.system("leaf")).font(.system(size: 30)).foregroundStyle(Theme.stitch) }
        case 5: MiniTile(letter: "A", icon: "leaf", size: 96, lit: true)
        default: HStack(spacing: 8) { MiniTile(letter: "A", icon: "leaf"); MiniTile(letter: "A", icon: "leaf"); MiniTile(letter: "A", icon: "leaf"); MiniTile(letter: "") }
        }
    }

    var keyRow: some View {
        VStack(spacing: 8) {
            HStack(spacing: 6) { ForEach(0..<3, id: \.self) { _ in MiniTile(size: 34) } }
            HStack(spacing: 14) { ForEach(["leaf", "spool", "mushroom"], id: \.self) { n in Image(systemName: KeyIcon.system(n)).font(.system(size: 20)).foregroundStyle(Theme.stitch) } }
        }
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
