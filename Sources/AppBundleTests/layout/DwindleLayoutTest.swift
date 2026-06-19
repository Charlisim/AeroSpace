@testable import AppBundle
import XCTest

@MainActor
final class DwindleLayoutTest: XCTestCase {
    override func setUp() async throws { setUpWorkspacesForTests() }

    func testNewWindowSplitsMostRecentWindowInsteadOfAddingThirdRootColumn() async throws {
        let workspace = Workspace.get(byName: name)
        let root = workspace.rootTilingContainer
        root.layout = .dwindle

        let first = TestWindow.new(id: 1, parent: root)
        assertEquals(first.focusWindow(), true)
        try await workspace.layoutWorkspace()

        let second = TestWindow.new(id: 2, parent: root)
        assertEquals(second.focusWindow(), true)
        try await second.relayoutWindow(on: workspace, forceTile: true)
        try await workspace.layoutWorkspace()

        let third = TestWindow.new(id: 3, parent: root)
        assertEquals(third.focusWindow(), true)
        try await third.relayoutWindow(on: workspace, forceTile: true)
        try await workspace.layoutWorkspace()

        assertEquals(root.layoutDescription, .dwindle([
            .window(1),
            .dwindle([.window(2), .window(3)]),
        ]))
        assertEquals(first.rect?.width, 960)
        assertEquals(second.rect?.width, 960)
        assertEquals(third.rect?.width, 960)
        assertEquals(second.rect?.height, 539.5)
        assertEquals(third.rect?.height, 539.5)
    }
}
