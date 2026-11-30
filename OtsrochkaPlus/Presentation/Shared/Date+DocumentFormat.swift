import Foundation

extension Date {
  /// Date style used on the electronic document, e.g. "28.01.2027".
  private static let documentDateStyle = Date.FormatStyle.dateTime
    .day(.twoDigits)
    .month(.twoDigits)
    .year()
    .locale(Locale(identifier: "uk_UA"))

  /// Formats the date as `dd.MM.yyyy`, matching the document reference design.
  var documentFormatted: String {
    formatted(Self.documentDateStyle)
  }
}
