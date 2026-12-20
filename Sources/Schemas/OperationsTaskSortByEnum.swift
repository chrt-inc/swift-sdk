import Foundation

public enum OperationsTaskSortByEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case deadlineTimestamp
    case completedAtTimestamp
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.deadlineTimestamp, .completedAtTimestamp]

    public init(rawValue: String) {
        switch rawValue {
        case "deadline_timestamp": self = .deadlineTimestamp
        case "completed_at_timestamp": self = .completedAtTimestamp
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .deadlineTimestamp: return "deadline_timestamp"
        case .completedAtTimestamp: return "completed_at_timestamp"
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