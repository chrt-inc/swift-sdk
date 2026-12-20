import Foundation

public enum DriverStatusEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case unassigned
    case assigned
    case inProgress
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.unassigned, .assigned, .inProgress]

    public init(rawValue: String) {
        switch rawValue {
        case "unassigned": self = .unassigned
        case "assigned": self = .assigned
        case "in_progress": self = .inProgress
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .unassigned: return "unassigned"
        case .assigned: return "assigned"
        case .inProgress: return "in_progress"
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