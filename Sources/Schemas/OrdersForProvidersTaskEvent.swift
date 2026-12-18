import Foundation

public enum OrdersForProvidersTaskEvent: String, Codable, Hashable, CaseIterable, Sendable {
    case draftStarted = "draft_started"
    case staged
    case attempted
    case completed
    case skipped
    case cancelled
    case exception
}