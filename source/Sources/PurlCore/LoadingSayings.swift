import Foundation

/// The little sayings under the loading bar. One per launch, in a fixed order, the first launch showing "Untangling letters...".
/// (Pure and platform-free so it is tested on Linux.)
public enum LoadingSayings {
    public static let all: [String] = [
        "Untangling letters...",
        "Winding the yarn...",
        "Threading the needle...",
        "Counting stitches...",
        "Fluffing the felt...",
        "Purl is stretching...",
        "Sorting the buttons...",
        "Hunting for the missing word...",
    ]
    /// The saying for the nth launch (0 = the very first). Wraps round; a negative count is treated as the first.
    public static func saying(launch: Int) -> String {
        all[((launch % all.count) + all.count) % all.count]
    }
}
