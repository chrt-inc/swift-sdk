import Foundation

public enum OrdersForProvidersPlannedWindowMode: String, Codable, Hashable, CaseIterable, Sendable {
    case overlaps
    case endsIn = "ends_in"
}