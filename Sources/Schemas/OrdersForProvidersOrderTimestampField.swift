import Foundation

public enum OrdersForProvidersOrderTimestampField: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case draftStartedAtTimestamp
    case stagedAtTimestamp
    case inProgressAtTimestamp
    case completedAtTimestamp
    case lastDeliveryTaskCompletedAtTimestamp
    case cancelledAtTimestamp
    case exceptionAtTimestamp
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.draftStartedAtTimestamp, .stagedAtTimestamp, .inProgressAtTimestamp, .completedAtTimestamp, .lastDeliveryTaskCompletedAtTimestamp, .cancelledAtTimestamp, .exceptionAtTimestamp]

    public init(rawValue: String) {
        switch rawValue {
        case "draft_started_at_timestamp": self = .draftStartedAtTimestamp
        case "staged_at_timestamp": self = .stagedAtTimestamp
        case "in_progress_at_timestamp": self = .inProgressAtTimestamp
        case "completed_at_timestamp": self = .completedAtTimestamp
        case "last_delivery_task_completed_at_timestamp": self = .lastDeliveryTaskCompletedAtTimestamp
        case "cancelled_at_timestamp": self = .cancelledAtTimestamp
        case "exception_at_timestamp": self = .exceptionAtTimestamp
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .draftStartedAtTimestamp: return "draft_started_at_timestamp"
        case .stagedAtTimestamp: return "staged_at_timestamp"
        case .inProgressAtTimestamp: return "in_progress_at_timestamp"
        case .completedAtTimestamp: return "completed_at_timestamp"
        case .lastDeliveryTaskCompletedAtTimestamp: return "last_delivery_task_completed_at_timestamp"
        case .cancelledAtTimestamp: return "cancelled_at_timestamp"
        case .exceptionAtTimestamp: return "exception_at_timestamp"
        case .__unknown(let rawValue): return rawValue
        }
    }

    public init(from decoder: Decoder) throws {
        self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}