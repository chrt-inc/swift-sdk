import Foundation

public enum AiRewriteLengthEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case shorter
    case same
    case longer
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.shorter, .same, .longer]

    public init(rawValue: String) {
        switch rawValue {
        case "shorter": self = .shorter
        case "same": self = .same
        case "longer": self = .longer
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .shorter: return "shorter"
        case .same: return "same"
        case .longer: return "longer"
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