#if canImport(SwiftUI) && canImport(AppKit)
import XCTest
import SwiftUI
@testable import PurlUI
import PurlCore

/// Renders screens to PNG on the Mac runner so the look can be checked without a phone.
/// Set PURL_SHOTS to a folder to keep the pictures (CI uploads that folder).
@MainActor
final class RenderTests: XCTestCase {
    func render(_ name: String, _ view: some View, size: CGSize) throws {
        let r = ImageRenderer(content: view.frame(width: size.width, height: size.height))
        r.scale = 2
        let image = try XCTUnwrap(r.nsImage, "\(name) did not render")
        let tiff = try XCTUnwrap(image.tiffRepresentation)
        let png = try XCTUnwrap(NSBitmapImageRep(data: tiff)?.representation(using: .png, properties: [:]))
        XCTAssertGreaterThan(png.count, 2000, "\(name) looks empty")
        if let dir = ProcessInfo.processInfo.environment["PURL_SHOTS"] {
            try FileManager.default.createDirectory(atPath: dir, withIntermediateDirectories: true)
            try png.write(to: URL(fileURLWithPath: dir).appendingPathComponent("\(name).png"))
        }
    }

    func testHubRenders() throws {
        let app = AppModel(store: nil)
        try render("hub-iphone", PurlRootView(model: app), size: CGSize(width: 393, height: 852))
        try render("hub-ipad", PurlRootView(model: app), size: CGSize(width: 820, height: 1180))
    }

    func testModelSavesAndNavigates() throws {
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent("purl-ui-\(UUID().uuidString)")
        let store = ProfileStore(folder: dir)
        let app = AppModel(store: store)
        app.update { $0.buttons = 77 }
        XCTAssertEqual(store.load().buttons, 77)
        app.go(.worlds); app.go(.map)
        XCTAssertEqual(app.path, [.worlds, .map])
        app.back(); XCTAssertEqual(app.path, [.worlds])
        app.home(); XCTAssertTrue(app.path.isEmpty)
    }
}
#endif
