import Foundation

/// Where saves go. The app passes the Application Support folder; iCloud Key-Value mirroring is a
/// second `CloudMirror` the app supplies (kept out of the core so it stays testable everywhere).
public protocol CloudMirror: AnyObject {
    /// The latest copy saved to iCloud, if any.
    func fetch() -> Data?
    func push(_ data: Data)
}

/// Local-first save file with a rolling backup, so a crash or a bad write never loses progress.
public final class ProfileStore {
    public let folder: URL
    public var cloud: CloudMirror?
    var file: URL { folder.appendingPathComponent("profile.json") }
    var backup: URL { folder.appendingPathComponent("profile.bak.json") }

    public init(folder: URL, cloud: CloudMirror? = nil) {
        self.folder = folder; self.cloud = cloud
        try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
    }

    /// Load the save: the file, else the backup, else iCloud, else a new profile. Always sanitised.
    public func load() -> Profile {
        for data in [try? Data(contentsOf: file), try? Data(contentsOf: backup), cloud?.fetch()] {
            if let data, let p = try? JSONDecoder().decode(Profile.self, from: data) { return p.sanitized() }
        }
        return Profile()
    }

    /// Save atomically; the previous good file becomes the backup. Returns false if the disk write failed.
    @discardableResult
    public func save(_ profile: Profile) -> Bool {
        guard let data = try? JSONEncoder().encode(profile) else { return false }
        let fm = FileManager.default
        if fm.fileExists(atPath: file.path), (try? Data(contentsOf: file)).flatMap({ try? JSONDecoder().decode(Profile.self, from: $0) }) != nil {
            try? fm.removeItem(at: backup); try? fm.copyItem(at: file, to: backup)
        }
        do { try data.write(to: file, options: .atomic) } catch { return false }
        cloud?.push(data)
        return true
    }

    /// Whichever of two profiles has gone further, for merging an iCloud copy from another device
    /// (never lowers progress, buttons or collectibles; never merges half of one into the other).
    public static func furtherAlong(_ a: Profile, _ b: Profile) -> Profile {
        func score(_ p: Profile) -> Int { p.prog.reduce(0, +) * 1000 + p.totalStars * 10 + p.owned.count + p.messages.reduce(0, +) }
        return score(a) >= score(b) ? a : b
    }
}
