import Foundation

/// user: the caller. assistant: Charlie.
public enum RoleType: String, Codable, Hashable, CaseIterable, Sendable {
    case user
    case assistant
}