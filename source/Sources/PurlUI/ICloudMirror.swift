#if canImport(SwiftUI)
import Foundation
import PurlCore

/// iCloud Key-Value mirror of the save, so progress follows the player across iPhone and iPad. The save is a few
/// kilobytes (the limit is 1 MB). Needs the iCloud key-value entitlement in the app target; without it the store still
/// works locally and nothing is lost, it just doesn't sync. Merging (never losing progress) is `ProfileMerge`.
public final class ICloudMirror: CloudMirror {
    static let key = "purl.profile.v2"
    private let kv = NSUbiquitousKeyValueStore.default
    public init() { kv.synchronize() }

    public func fetch() -> Data? { kv.data(forKey: Self.key) }

    public func push(_ data: Data) {
        guard data.count < 900_000 else { return }          // never exceed the key-value limit
        kv.set(data, forKey: Self.key)
        kv.synchronize()
    }

    /// Call `onChange` when another device uploads a newer copy (and once the first download arrives).
    public func observe(_ onChange: @escaping @Sendable () -> Void) -> NSObjectProtocol {
        NotificationCenter.default.addObserver(forName: NSUbiquitousKeyValueStore.didChangeExternallyNotification, object: kv, queue: .main) { _ in onChange() }
    }
}
#endif
