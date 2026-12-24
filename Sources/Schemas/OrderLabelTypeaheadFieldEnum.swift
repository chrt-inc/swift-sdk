import Foundation

public enum OrderLabelTypeaheadFieldEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case coordinatorLabel
    case executorLabel
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.coordinatorLabel, .executorLabel]

    public init(rawValue: String) {
        switch rawValue {
        case "coordinator_label": self = .coordinatorLabel
        case "executor_label": self = .executorLabel
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .coordinatorLabel: return "coordinator_label"
        case .executorLabel: return "executor_label"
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