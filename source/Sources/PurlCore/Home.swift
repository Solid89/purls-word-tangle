import Foundation

/// Purl's home: collectibles sit in numbered shelf spaces, and some can be bought with buttons.
extension Profile {
    public static let homeRooms = 3
    public static let spacesPerRoom = 14
    public static var homeSpaces: Int { homeRooms * spacesPerRoom }
    /// Owning Moonlight (collectible 42) opens two extra spaces, numbered right after the shelves.
    public static let moonlight = 42
    public static var moonlightSpaces: [Int] { [homeSpaces, homeSpaces + 1] }
    public var hasMoonlight: Bool { owned.contains(Self.moonlight) }
    /// Whether a space can hold something: the shelf spaces always, the two Moonlight ones once Moonlight is owned.
    public func spaceOpen(_ slot: Int) -> Bool {
        (0..<Self.homeSpaces).contains(slot) || (Self.moonlightSpaces.contains(slot) && hasMoonlight)
    }

    /// Put an owned collectible into a space. One already placed moves; if the space is taken, the two trade places.
    @discardableResult
    public mutating func place(_ c: Int, in slot: Int) -> Bool {
        guard owned.contains(c), spaceOpen(slot) else { return false }
        let old = placed.first(where: { $0.value == c })?.key
        let other = placed[slot]
        if let old { placed[old] = nil; if let other, old != slot { placed[old] = other } }
        placed[slot] = c
        return true
    }

    /// Take a collectible off its shelf and back to the tray.
    public mutating func unplace(slot: Int) { placed[slot] = nil }

    /// The collectible that is not placed anywhere yet.
    public var loose: [Int] { owned.filter { c in !placed.values.contains(c) } }

    /// Buttons price of a collectible in Purl's shop, if it is for sale (and not owned yet).
    public func shopPrice(_ c: Int, steps: [[Int]]) -> Int? {
        guard !owned.contains(c), let s = steps.first(where: { $0.count == 2 && $0[0] == c }) else { return nil }
        return s[1]
    }

    /// Buy a collectible with buttons. False if it isn't for sale, is owned, or costs more than we have.
    @discardableResult
    public mutating func buyDecoration(_ c: Int, steps: [[Int]]) -> Bool {
        guard let price = shopPrice(c, steps: steps), spend(buttons: price) else { return false }
        owned.append(c)
        return true
    }

    /// Secret messages hung up so far: the first `messages[w]` of each world's ten.
    public var hung: [Int] {
        (0..<messages.count).flatMap { w in (0..<min(10, messages[w])).map { w * 10 + $0 } }
    }
}
