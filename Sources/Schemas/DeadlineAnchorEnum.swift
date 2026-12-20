import Foundation

/// What an entry's `deadline_offset_seconds` is measured from.
///
/// Resolved in a single forward pass at apply time (see module docstring).
public enum DeadlineAnchorEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case fromFirstTask
    case fromPreviousTask
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.fromFirstTask, .fromPreviousTask]

    public init(rawValue: String) {
        switch rawValue {
        case "from_first_task": self = .fromFirstTask
        case "from_previous_task": self = .fromPreviousTask
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .fromFirstTask: return "from_first_task"
        case .fromPreviousTask: return "from_previous_task"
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