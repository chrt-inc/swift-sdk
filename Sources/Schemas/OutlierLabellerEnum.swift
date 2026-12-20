import Foundation

public enum OutlierLabellerEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case movingpandas
    case user
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.movingpandas, .user]

    public init(rawValue: String) {
        switch rawValue {
        case "movingpandas": self = .movingpandas
        case "user": self = .user
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .movingpandas: return "movingpandas"
        case .user: return "user"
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