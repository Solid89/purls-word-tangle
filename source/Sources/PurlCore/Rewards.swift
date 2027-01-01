import Foundation

/// What a finished puzzle pays. Numbers are the web build's, which the spec's achievements and store
/// prices were priced against; change them here and nowhere else.
public enum Pay {
    public static let firstLevel = 35, firstStarLevel = 60, replay = 5, perNewStar = 10
    public static let earlyBonusLetter = 10      // per bonus letter typed before it dropped in
    public static let daily = 50
    public static let eventLevel = 40
    public static let finds = [4, 9, 14, 19]     // path levels where a collectible waits (the first three pay one)
    /// Streak milestones and the collectible each one gives: (days in a row, collectible index).
    public static let streakGifts: [(days: Int, collectible: Int)] = [(3, 14), (7, 15), (14, 16), (21, 17), (30, 18), (50, 19)]
    /// The collectible waiting at one of a world's finds.
    public static func find(world w: Int, at i: Int) -> Int { i < 2 ? w * 2 + i : 28 + w }
}

public struct LevelAward: Equatable, Sendable {
    public var buttons: Int
    public var stars: Int
    public var first: Bool            // first time this level was finished: full pay
    public var collectible: Int?
    public var rosette: Bool          // the bonus word was solved first
    public var finishedWorld: Bool    // this was the world's twentieth level
}

public struct DailyAward: Equatable, Sendable {
    public var buttons: Int
    public var streak: Int
    public var collectibles: [Int]
    public var usedSpare: Bool
}

public struct EventAward: Equatable, Sendable {
    public var buttons: Int
    public var collectible: Int?
    public var done: Int
}

public extension Profile {
    /// Finish a path or star level. Progress and prizes count the moment the puzzle is won.
    @discardableResult
    mutating func finishLevel(world w: Int, level lv: Int, puzzle p: PuzzleState, today: Int = DayClock.dayNumber()) -> LevelAward {
        markAwards(today: today)            // before: awards reached in an older save get no day
        let first = lv < Profile.pathLevels ? lv >= prog[w] : rate[w][lv] == 0
        let at = Pay.finds.firstIndex(of: lv)
        let c = (at != nil && at! < 3) ? Pay.find(world: w, at: at!) : nil
        let got = (first && c != nil && !owned.contains(c!)) ? c : nil
        let rosetted = p.early > 0
        let shone = p.stars + (rosetted ? 1 : 0)
        let more = max(0, shone - rate[w][lv])
        let earn = first ? (lv >= Profile.pathLevels ? Pay.firstStarLevel : Pay.firstLevel) + p.early * Pay.earlyBonusLetter
                         : Pay.replay + more * Pay.perNewStar
        if lv < Profile.pathLevels { prog[w] = max(prog[w], lv + 1) }
        rate[w][lv] = max(rate[w][lv], shone)
        if rosetted { if !rosette[w][lv] { noteRosette(today: today) }; rosette[w][lv] = true }
        if let got { owned.append(got) }
        buttons += earn; noteEarned(earn)
        noteGoal(day: today, level: true, early: p.early > 0)
        if first && p.used == 0 { var s = stats; s.unaided += 1; stats = s }
        markAwards(today: today)
        return LevelAward(buttons: earn, stars: shone, first: first, collectible: got, rosette: rosetted, finishedWorld: first && lv == 19)
    }

    /// Finish today's daily puzzle (`day` is the day number). One more day in a row, and gifts on milestones.
    @discardableResult
    mutating func finishDaily(day n: Int, puzzle p: PuzzleState) -> DailyAward { finishDaily(day: n, early: p.early) }

    /// The daily's payout itself: `early` counts bonus letters typed early (a Secret Messages daily has none).
    @discardableResult
    mutating func finishDaily(day n: Int, early: Int) -> DailyAward {
        markAwards(today: n)
        let save = lastDaily == n - 2 && spare > 0 && streak > 0
        let newStreak = (lastDaily == n - 1 || save) ? streak + 1 : 1
        let gifts = Pay.streakGifts.filter { newStreak >= $0.days && !owned.contains($0.collectible) }.map(\.collectible)
        let earn = Pay.daily + early * Pay.earlyBonusLetter
        spare = newStreak % 7 == 0 ? 1 : (save ? 0 : spare)
        if save { savedDays = Array((savedDays.suffix(20)) + [n - 1]) }
        solvedDays = Array(solvedDays.suffix(20) + [n])
        streak = newStreak; best = max(best, newStreak); lastDaily = n
        owned += gifts; buttons += earn; noteEarned(earn)
        var st = stats; st.dailies += 1; stats = st
        noteGoal(day: n, daily: true, early: early > 0)
        if early > 0 { noteRosette(today: n) }
        markAwards(today: n)
        return DailyAward(buttons: earn, streak: newStreak, collectibles: gifts, usedSpare: save)
    }

    /// Finish level `index` (0...4) of a seasonal event. `key` is the event's key for that year, `collectible` its prize.
    @discardableResult
    mutating func finishEvent(key: String, index i: Int, collectible c: Int, puzzle p: PuzzleState, today: Int = DayClock.dayNumber()) -> EventAward {
        markAwards(today: today)
        if p.early > 0 && i >= events[key] ?? 0 { noteRosette(today: today, event: true) }      // a level's rosette counts once
        let done = max(events[key] ?? 0, i + 1)
        events[key] = done
        let got = (done > 4 && !owned.contains(c)) ? c : nil
        if let got { owned.append(got) }
        let earn = Pay.eventLevel + p.early * Pay.earlyBonusLetter
        buttons += earn; noteEarned(earn)
        noteGoal(day: today, early: p.early > 0)
        markAwards(today: today)
        return EventAward(buttons: earn, collectible: got, done: done)
    }

    /// The daily bonus ladder: 7 days. Day 7 is a surprise collectible (or 100 buttons when the home is full).
    enum LadderPrize: Equatable, Sendable { case buttons(Int), hints(Int), checks(Int), collectible(Int), fullHome(buttons: Int) }

    static let ladder: [LadderPrize] = [.buttons(20), .hints(1), .buttons(40), .checks(2), .buttons(60), .hints(2), .collectible(-1)]

    /// Claim today's step on the ladder. Returns what was given, or nil if already claimed.
    @discardableResult
    mutating func claimLadder(date: String, shopIds: [Int] = [20, 21, 22, 23, 24, 25, 26, 27]) -> LadderPrize? {
        guard !ladderClaimed else { return nil }
        ladderClaimed = true; ladderOn = date
        switch Self.ladder[ladderDay - 1] {
        case .buttons(let n): buttons += n; noteEarned(n); return .buttons(n)
        case .hints(let n): hints += n; return .hints(n)
        case .checks(let n): checks += n; return .checks(n)
        case .collectible, .fullHome:
            if let c = (shopIds + Array(0..<14)).first(where: { !owned.contains($0) }) { owned.append(c); return .collectible(c) }
            buttons += 100; noteEarned(100); return .fullHome(buttons: 100)
        }
    }
}

/// Day numbers, as the web build counts them: whole days since 1970 for a calendar date, and the weekday
/// rotation that puts Woolly Hollow on Mondays and Moonrock Mile on Sundays.
public enum DayClock {
    public static func dayNumber(_ date: Date = Date(), calendar: Calendar = .current) -> Int {
        let c = calendar.dateComponents([.year, .month, .day], from: date)
        var utc = Calendar(identifier: .gregorian); utc.timeZone = TimeZone(identifier: "UTC")!
        let d = utc.date(from: DateComponents(year: c.year, month: c.month, day: c.day))!
        return Int((d.timeIntervalSince1970 / 86400).rounded())
    }
    /// 0 = Woolly Hollow on Monday ... 6 = Moonrock Mile on Sunday.
    public static func world(forDay n: Int) -> Int { ((n + 3) % 7 + 7) % 7 }
    public static func dateString(_ date: Date = Date(), calendar: Calendar = .current) -> String {
        let c = calendar.dateComponents([.year, .month, .day], from: date)
        return "\(c.year!)-\(c.month!)-\(c.day!)"
    }
}

// MARK: secret messages (the back of the quilt)

public extension Pay {
    static let message = 40
    static let messageClean = 15
}

public extension Profile {
    static let turnAt = 5          // the quilt's corner comes loose after this many levels in Woolly Hollow

    /// Whether the back of the quilt can be read yet.
    var isQuiltTurned: Bool { prog[0] >= Self.turnAt }

    /// How many worlds' messages can be read: each opens after its own first five levels.
    var messageWorldsOpen: Int {
        var n = 1
        while n < Self.worlds, prog[n] >= Self.turnAt { n += 1 }
        return n
    }

    /// The message a player may read next in a world (the first one not yet read).
    func nextMessage(world w: Int) -> Int? { Self.story(world: w).first { messages[$0] == 0 } }

    /// The four messages of each world that open on the path, at levels 5, 10, 15 and 20: the theft, a clue, the next friend to ask, and
    /// the ending. The other six of each world are the Daily's secret messages.
    static let storyPicks = [[0, 3, 8, 9], [0, 5, 7, 9], [0, 1, 6, 9], [0, 3, 8, 9], [0, 4, 5, 9], [0, 5, 7, 9], [0, 3, 7, 9]]
    static func story(world w: Int) -> [Int] { storyPicks[w].map { w * 10 + $0 } }
    static var storyCount: Int { storyPicks.joined().count }
    func storyRead(world w: Int) -> Int { Self.story(world: w).filter { messages[$0] > 0 }.count }

    /// How many main levels a player finishes in a world before its next secret message opens (counting 5, 4 … 0 on the level page).
    public static let levelsPerMessage = 5

    /// The secret message waiting next in a world and how many path levels are left before it opens (0 = open now);
    /// nil when every message in the world has been read. The level page shows a padlock with this countdown, and the
    /// envelope once it reaches 0. Finishing the message makes the countdown start again.
    public func secretStatus(world w: Int) -> (index: Int, left: Int)? {
        guard w >= 0, w < Self.worlds, let i = nextMessage(world: w) else { return nil }
        let place = Self.story(world: w).firstIndex(of: i)!
        return (i, max(0, (place + 1) * Self.levelsPerMessage - prog[w]))
    }

    /// A message can be opened if it is read already (to read again) or is the next one in its world and the countdown has run out.
    func canRead(message i: Int) -> Bool {
        guard i >= 0, i < Self.messageCount else { return false }
        if messages[i] > 0 { return true }
        guard isQuiltTurned else { return false }
        let w = i / 10
        guard w < messageWorldsOpen else { return false }
        return nextMessage(world: w) == i && secretStatus(world: w)?.left == 0
    }

    /// Record a finished message and pay once. Reading a message again never pays.
    @discardableResult
    mutating func finishMessage(_ i: Int, puzzle: SecretPuzzle) -> (stars: Int, buttons: Int)? {
        guard i >= 0, i < Self.messageCount, messages[i] == 0, puzzle.state.won else { return nil }
        let clean = puzzle.state.used == 0 && !puzzle.state.slip
        let earn = Pay.message + (clean ? Pay.messageClean : 0)
        messages[i] = puzzle.shone; buttons += earn; noteEarned(earn)
        return (puzzle.shone, earn)
    }
}
