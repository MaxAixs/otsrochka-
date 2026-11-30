import Foundation
import XCTest

@testable import OtsrochkaPlus

/// Verifies the short document date format (`dd.MM.yyyy`).
final class DateDocumentFormatTests: XCTestCase {
  func testDocumentFormattedUsesDots() throws {
    var components = DateComponents()
    components.year = 2027
    components.month = 1
    components.day = 28
    let date = try XCTUnwrap(Calendar(identifier: .gregorian).date(from: components))

    XCTAssertEqual(date.documentFormatted, "28.01.2027")
  }

  func testDocumentFormattedPadsSingleDigitDayAndMonth() throws {
    var components = DateComponents()
    components.year = 2026
    components.month = 3
    components.day = 5
    let date = try XCTUnwrap(Calendar(identifier: .gregorian).date(from: components))

    XCTAssertEqual(date.documentFormatted, "05.03.2026")
  }
}
