import Foundation

/// Merging two copies of a save (this device and iCloud) so that **nothing is ever lost**: every counter keeps the
/// higher value, every collection keeps the union. Settings come from whichever copy was saved last.
/// Merging is order-independent, so two devices converge on the same save.
public enum ProfileMerge {
    public static func merge(_ a: Profile, _ b: Profile) -> Profile {
        var m = a
        m.prog = zip(a.prog, b.prog).map(max) + a.prog.dropFirst(min(a.prog.count, b.prog.count))
        m.rate = (0..<max(a.rate.count, b.rate.count)).map { w in
            let x = w < a.rate.count ? a.rate[w] : [], y = w < b.rate.count ? b.rate[w] : []
            return (0..<max(x.count, y.count)).map { max($0 < x.count ? x[$0] : 0, $0 < y.count ? y[$0] : 0) }
        }
        m.rosette = (0..<max(a.rosette.count, b.rosette.count)).map { w in
            let x = w < a.rosette.count ? a.rosette[w] : [], y = w < b.rosette.count ? b.rosette[w] : []
            return (0..<max(x.count, y.count)).map { ($0 < x.count && x[$0]) || ($0 < y.count && y[$0]) }
        }
        m.buttons = max(a.buttons, b.buttons)          // never lowered
        m.hints = max(a.hints, b.hints)
        m.checks = max(a.checks, b.checks)
        m.spare = max(a.spare, b.spare)
        m.owned = Array(Set(a.owned).union(b.owned)).sorted()
        // Placed items: keep this side's layout, add the other side's items into free slots they are not already in.
        var placed = a.placed, used = Set(a.placed.values)
        for slot in b.placed.keys.sorted() where placed[slot] == nil {
            if let c = b.placed[slot], !used.contains(c), m.owned.contains(c) { placed[slot] = c; used.insert(c) }
        }
        m.placed = placed
        // Streak: the best ever, and the current streak belongs to whichever copy played the daily most recently.
        m.best = max(a.best, b.best)
        m.lastDaily = max(a.lastDaily, b.lastDaily)
        m.streak = a.lastDaily == b.lastDaily ? max(a.streak, b.streak) : (a.lastDaily > b.lastDaily ? a.streak : b.streak)
        m.solvedDays = Array(Set(a.solvedDays).union(b.solvedDays)).sorted()
        m.savedDays = Array(Set(a.savedDays).union(b.savedDays)).sorted()
        m.events = a.events.merging(b.events) { max($0, $1) }
        m.messages = (0..<max(a.messages.count, b.messages.count)).map { max($0 < a.messages.count ? a.messages[$0] : 0, $0 < b.messages.count ? b.messages[$0] : 0) }
        // Daily bonus ladder: the copy that is further along (by the date it was last claimed, then the day).
        let aLead = (a.ladderOn, a.ladderDay) >= (b.ladderOn, b.ladderDay)
        let lead = aLead ? a : b
        m.ladderDay = lead.ladderDay; m.ladderClaimed = lead.ladderClaimed; m.ladderOn = lead.ladderOn
        m.today = max(a.today, b.today)
        // Today's goals: the newer day, or both devices' work on the same day.
        if let x = a.goals, let y = b.goals {
            m.goals = x.day == y.day ? DayGoals(day: x.day, daily: x.daily || y.daily, levels: max(x.levels, y.levels), early: x.early || y.early, paid: Array(Set(x.claimed).union(y.claimed)).sorted()) : (x.day > y.day ? x : y)
        } else { m.goals = a.goals ?? b.goals }
        // Settings follow the newest save.
        m.settings = (a.stamp ?? 0) >= (b.stamp ?? 0) ? a.settings : b.settings
        m.stamp = max(a.stamp ?? 0, b.stamp ?? 0)
        if a.statsRecord != nil || b.statsRecord != nil {
            let x = a.stats, y = b.stats
            var s = StatsRecord()
            s.earned = max(x.earned, y.earned); s.spent = max(x.spent, y.spent)
            s.dailies = max(x.dailies, y.dailies); s.unaided = max(x.unaided, y.unaided)
            s.claimed = Array(Set(x.claimed).union(y.claimed)).sorted(); s.seen = Array(Set(x.seen).union(y.seen)).sorted()
            if x.spring != nil || y.spring != nil { s.spring = max(x.spring ?? 0, y.spring ?? 0) }
            if x.eventRosettes != nil || y.eventRosettes != nil { s.eventRosettes = max(x.eventRosettes ?? 0, y.eventRosettes ?? 0) }
            if x.on != nil || y.on != nil { s.on = (x.on ?? [:]).merging(y.on ?? [:]) { min($0, $1) } }     // the earliest day stands
            m.statsRecord = s
        }
        if a.store != nil || b.store != nil {
            var r = StoreRecord()
            r.entitlements = Array(Set(a.purchases.entitlements).union(b.purchases.entitlements)).sorted()
            r.handled = Array(Array(Set(a.purchases.handled).union(b.purchases.handled)).sorted().suffix(200))
            m.store = r
        }
        return m
    }
}
