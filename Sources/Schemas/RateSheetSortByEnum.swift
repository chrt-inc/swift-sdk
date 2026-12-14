import Foundation

public enum RateSheetSortByEnum: String, Codable, Hashable, CaseIterable, Sendable {
    case name
    case createdAtTimestamp = "created_at_timestamp"
}