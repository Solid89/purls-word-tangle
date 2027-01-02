#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// Kelly's event placard (top left of the level page): her felt board, the event's word on her four coloured squares, and the time
/// left on the red strip. Word and time are live text. Laid out on her 1433 x 1098 picture.
struct EventPlacard: View {
    let width: CGFloat
    var fixed: Date? = nil                      // the Mac render test sets the day
    private var k: CGFloat { width / 1433 }
    private static let cream = Color(red: 0.98, green: 0.89, blue: 0.71), edge = Color(red: 0.81, green: 0.62, blue: 0.38)

    var body: some View {
        if let fixed { board(EventSign(on: fixed)) } else {
            TimelineView(.periodic(from: .now, by: 20)) { t in board(EventSign(on: t.date)) }
        }
    }

    static func label(_ s: EventSign) -> String { s.running ? "\(S.eventTitle): \(s.word.lowercased()), \(s.time)" : "\(S.eventNext): \(s.word.lowercased()), \(S.eventIn(s.time))" }

    private func board(_ sign: EventSign) -> some View {
        let letters = sign.word.map(String.init)
        return ZStack(alignment: .topLeading) {
            Pic("ev-board", stretch: true).frame(width: 1433 * k, height: 1098 * k)
            ForEach(Array(letters.enumerated()), id: \.offset) { i, c in square(c, i, of: letters.count) }
            Text(sign.running ? sign.time : S.eventIn(sign.time))
                .font(.system(size: 108 * k, weight: .heavy, design: .rounded)).lineLimit(1).minimumScaleFactor(0.6)
                .foregroundStyle(Self.cream)
                .shadow(color: Self.edge, radius: 0, y: 3 * k).shadow(color: .black.opacity(0.45), radius: 5 * k, y: 7 * k)
                .frame(width: 500 * k, height: 140 * k).rotationEffect(.degrees(-3.2)).position(x: 793 * k, y: 840 * k)
        }
        .frame(width: 1433 * k, height: 1098 * k)
        .compositingGroup()                     // and one for the whole board
        .accessibilityElement(children: .ignore).accessibilityLabel(Self.label(sign))
    }

    /// One felt square with its letter. The squares shrink to fit the word and rise in a gentle arc, as on her picture.
    private func square(_ c: String, _ i: Int, of n: Int) -> some View {
        let t: Double = n > 1 ? Double(i) / Double(n - 1) : 0.5
        let pitch: Double = 1012 / Double(n), w: Double = pitch * 1.03, h: Double = min(330, w * 1.5)
        let x: Double = 132 + pitch * (Double(i) + 0.5)
        let y: Double = 566 - 38 * t - 38 * sin(Double.pi * t)
        return ZStack {
            Pic("ev-t\(i % 4)", stretch: true)
            Text(c).font(.system(size: w * 0.88 * k, weight: .heavy, design: .rounded)).foregroundStyle(Self.cream)
                .shadow(color: Self.edge, radius: 0, y: 3 * k).shadow(color: .black.opacity(0.4), radius: 6 * k, y: 8 * k).fixedSize()
        }
        .frame(width: w * k, height: h * k)
        .compositingGroup()                     // one shadow for the square, not one more for its letter
        .shadow(color: Color(red: 0.3, green: 0.14, blue: 0.04).opacity(0.5), radius: 6 * k, y: 7 * k)
        .rotationEffect(.degrees(-8 + 12 * t)).position(x: x * k, y: y * k)
    }
}
#endif
