import Foundation

public enum TaskGroupProviderRoleFilterEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case all
    case coordinator
    case executor
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.all, .coordinator, .executor]

    public init(rawValue: String) {
        switch rawValue {
        case "all": self = .all
        case "coordinator": self = .coordinator
        case "executor": self = .executor
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .all: return "all"
        case .coordinator: return "coordinator"
        case .executor: return "executor"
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