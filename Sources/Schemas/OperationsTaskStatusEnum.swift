import Foundation

/// Operator-driven lifecycle of an operations task.
///
/// Manually driven by operators for now (no automatic transitions). Kept
/// structurally parallel to the Check status model in anticipation of the
/// eventual Task <-> Check merge.
public enum OperationsTaskStatusEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case notStarted
    case inProgress
    case blocked
    case completed
    case skipped
    case cancelled
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.notStarted, .inProgress, .blocked, .completed, .skipped, .cancelled]

    public init(rawValue: String) {
        switch rawValue {
        case "not_started": self = .notStarted
        case "in_progress": self = .inProgress
        case "blocked": self = .blocked
        case "completed": self = .completed
        case "skipped": self = .skipped
        case "cancelled": self = .cancelled
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .notStarted: return "not_started"
        case .inProgress: return "in_progress"
        case .blocked: return "blocked"
        case .completed: return "completed"
        case .skipped: return "skipped"
        case .cancelled: return "cancelled"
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