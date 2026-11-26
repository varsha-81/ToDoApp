import XCTest
@testable import TodoCore

final class TodoItemTests: XCTestCase {
    func testMakeTrimsWhitespace() {
        XCTAssertEqual(TodoItem.make(title: "   Buy groceries  ")?.title, "Buy groceries")
    }

    func testMakeRejectsBlankTitle() {
        XCTAssertNil(TodoItem.make(title: "   "))
    }

    func testNewItemIsNotCompleted() throws{
        let item = try XCTUnwrap(TodoItem.make(title: "Task"))
        XCTAssertFalse(item.isCompleted)
    }

    func testEachItemGetsUniqueID() throws {
        let a = try XCTUnwrap(TodoItem.make(title: "A"))
        let b = try XCTUnwrap(TodoItem.make(title: "A"))
        XCTAssertNotEqual(a.id, b.id)
    }
}