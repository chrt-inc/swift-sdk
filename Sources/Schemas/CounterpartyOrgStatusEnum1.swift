import Foundation

public enum CounterpartyOrgStatusEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case onboarding
    case active
    case hold
    case redZone
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.onboarding, .active, .hold, .redZone]

    public init(rawValue: String) {
        switch rawValue {
        case "onboarding": self = .onboarding
        case "active": self = .active
        case "hold": self = .hold
        case "red_zone": self = .redZone
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .onboarding: return "onboarding"
        case .active: return "active"
        case .hold: return "hold"
        case .redZone: return "red_zone"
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