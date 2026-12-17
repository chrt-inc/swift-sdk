import Foundation

public enum TableQueryPreflightOutcomeEnum: String, Codable, Hashable, CaseIterable, Sendable {
    case resolved
    case partial
    case unsupportedHandoff = "unsupported_handoff"
}