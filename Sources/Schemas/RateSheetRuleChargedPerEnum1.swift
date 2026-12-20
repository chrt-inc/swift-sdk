import Foundation

public enum RateSheetRuleChargedPerEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case order
    case taskGroup
    case task
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.order, .taskGroup, .task]

    public init(rawValue: String) {
        switch rawValue {
        case "order": self = .order
        case "task_group": self = .taskGroup
        case "task": self = .task
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .order: return "order"
        case .taskGroup: return "task_group"
        case .task: return "task"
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