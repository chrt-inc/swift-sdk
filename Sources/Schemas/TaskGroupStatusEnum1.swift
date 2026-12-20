import Foundation

public enum TaskGroupStatusEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case draft
    case staged
    case inProgress
    case completed
    case skipped
    case cancelled
    case exception
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.draft, .staged, .inProgress, .completed, .skipped, .cancelled, .exception]

    public init(rawValue: String) {
        switch rawValue {
        case "draft": self = .draft
        case "staged": self = .staged
        case "in_progress": self = .inProgress
        case "completed": self = .completed
        case "skipped": self = .skipped
        case "cancelled": self = .cancelled
        case "exception": self = .exception
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .draft: return "draft"
        case .staged: return "staged"
        case .inProgress: return "in_progress"
        case .completed: return "completed"
        case .skipped: return "skipped"
        case .cancelled: return "cancelled"
        case .exception: return "exception"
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