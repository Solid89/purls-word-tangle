import Foundation

// Content is data, not code: worlds, levels, daily puzzles, events and messages are JSON files in
// Resources/, so a free drop (new world + 10 messages every six weeks) is a data change.
// The JSON was derived from the frozen web build by tools/extract-content.js.

/// A square in a puzzle: word `w`, letter `i`. The bonus word is the row after the last main word.
public struct Cell: Hashable, Codable, Sendable {
    public var w: Int
    public var i: Int
    public init(_ w: Int, _ i: Int) { self.w = w; self.i = i }
    public init(w: Int, i: Int) { self.w = w; self.i = i }
    /// The web build's square number (word * 10 + letter). Words have at most nine letters.
    var id: Int { w * 10 + i }
}

/// A cog (Brassworks): this square is turned through `letters` instead of typed.
public struct CogSpec: Codable, Hashable, Sendable {
    public var w: Int
    public var i: Int
    public var letters: String
}

public struct Level: Codable, Hashable, Sendable {
    public var title: String          // the level title is the clue
    public var hint: String           // what the clue means
    public var words: [String]
    public var bonus: String          // the star word
    public var given: [Cell]          // squares filled in from the start (and where the bonus letters drop from)
    public var cogLineWords: [Int]?   // words whose cog yarn stays hidden until the cog is set
    public var ice: [Cell]?           // Glimmer Glacier: squares frozen until the squares beside them are right
    public var cogs: [CogSpec]?
    public var pairs: [Cell]?         // Sugar Cliffs: the first square of each stuck pair of candies
    public var seeds: Bool?           // Clay Garden: words sprout one at a time

    /// All rows including the bonus word, which is last.
    public var rows: [String] { words + [bonus] }
}

public struct World: Codable, Hashable, Sendable {
    public var id: String             // wool, wood, candy, clay, ice, brass, moon
    public var name: String
    public var mate: String           // the world's mascot
    public var index: Int
}

public struct Message: Codable, Hashable, Sendable {
    public var index: Int
    public var world: Int
    public var title: String
    public var rows: [String]         // the phrase as upper-case rows
    public var display: [String]      // the phrase as written when it hangs in its hoop
    public var symbols: [String: String]   // letter -> the icon that stands for it
    public var given: String          // letters shown from the start
    public var pays: [String]
    /// World-specific twists (keys r, x, y), kept raw until the cryptogram engine is ported.
    public var extra: [String: JSONValue]
}

/// Any JSON value, for content the cryptogram engine has not interpreted yet.
public enum JSONValue: Codable, Hashable, Sendable {
    case null, bool(Bool), number(Double), string(String), array([JSONValue]), object([String: JSONValue])
    public init(from d: Decoder) throws {
        let c = try d.singleValueContainer()
        if c.decodeNil() { self = .null }
        else if let v = try? c.decode(Bool.self) { self = .bool(v) }
        else if let v = try? c.decode(Double.self) { self = .number(v) }
        else if let v = try? c.decode(String.self) { self = .string(v) }
        else if let v = try? c.decode([JSONValue].self) { self = .array(v) }
        else { self = .object(try c.decode([String: JSONValue].self)) }
    }
    public func encode(to e: Encoder) throws {
        var c = e.singleValueContainer()
        switch self {
        case .null: try c.encodeNil()
        case .bool(let v): try c.encode(v)
        case .number(let v): try c.encode(v)
        case .string(let v): try c.encode(v)
        case .array(let v): try c.encode(v)
        case .object(let v): try c.encode(v)
        }
    }
}

public struct Collectible: Codable, Hashable, Sendable {
    public var id: String
    public var name: String
}

public struct Season: Codable, Hashable, Sendable {
    public var id: String
    public var w: Int
    public var c: Int
    public var from: [Int]
    public var to: [Int]
    public var n: String
}

/// Web-build economy numbers, kept as the reference. The spec's store prices and achievements
/// supersede anything here that disagrees.
public struct Economy: Codable, Sendable {
    public var shopSteps: [[Int]]
    public var streakGifts: [[Int]]
    public var starsNeeded: [Int]
    public var finds: [Int]
    public var seasons: [Season]
    public var dailyLadder: [[JSONValue]]
}

public enum ContentError: Error { case missing(String), bad(String) }

public final class Content: @unchecked Sendable {
    public let worlds: [World]
    public let levels: [String: [Level]]
    public let daily: [String: [Level]]
    public let events: [String: [Level]]
    public let messages: [Message]
    public let collectibles: [Collectible]
    public let economy: Economy

    public static let shared: Content = {
        do { return try Content(bundle: Bundle.module) } catch { fatalError("PurlCore content failed to load: \(error)") }
    }()

    public init(bundle: Bundle) throws {
        func load<T: Decodable>(_ name: String, as: T.Type) throws -> T {
            guard let url = bundle.url(forResource: name, withExtension: "json", subdirectory: "Resources")
                    ?? bundle.url(forResource: name, withExtension: "json") else { throw ContentError.missing(name) }
            return try JSONDecoder().decode(T.self, from: Data(contentsOf: url))
        }
        worlds = try load("worlds", as: [World].self)
        levels = try load("levels", as: [String: [Level]].self)
        daily = try load("daily", as: [String: [Level]].self)
        events = try load("events", as: [String: [Level]].self)
        messages = try load("messages", as: [Message].self)
        collectibles = try load("collectibles", as: [Collectible].self)
        economy = try load("economy", as: Economy.self)
    }

    public func level(world: Int, index: Int) -> Level { levels[worlds[world].id]![index] }
}
