import Foundation

public enum ServiceLineEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case onDemand
    case routed
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.onDemand, .routed]

    public init(rawValue: String) {
        switch rawValue {
        case "on_demand": self = .onDemand
        case "routed": self = .routed
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .onDemand: return "on_demand"
        case .routed: return "routed"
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