import Foundation

public enum Role: String, Codable, Hashable, CaseIterable, Sendable {
    case admin
    case member
    case driver
}