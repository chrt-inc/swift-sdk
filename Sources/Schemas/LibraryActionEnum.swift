import Foundation

public enum LibraryActionEnum: String, Codable, Hashable, CaseIterable, Sendable {
    case listTableViews
    case createTableView
    case readTableView
    case updateTableView
    case deleteTableView
}