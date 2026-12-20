import Foundation

public enum ShippingIntegrationOrderStopTypeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case pickup
    case delivery
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.pickup, .delivery]

    public init(rawValue: String) {
        switch rawValue {
        case "pickup": self = .pickup
        case "delivery": self = .delivery
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .pickup: return "pickup"
        case .delivery: return "delivery"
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