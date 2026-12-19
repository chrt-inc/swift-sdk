import Foundation

public enum TaskGroupStatusEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case draft
    case staged
    case inProgress
    case completed
    case skipped
    case cancelled
    case exception
    case unknown(String)

    /// The statuses defined by the API schema, in declaration order.
    public static let allCases: [Self] = [
        .draft, .staged, .inProgress, .completed, .skipped, .cancelled, .exception,
    ]

    public init?(rawValue: String) {
        self = Self.allCases.first { $0.rawValue == rawValue } ?? .unknown(rawValue)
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
        case .unknown(let value): return value
        }
    }
}
