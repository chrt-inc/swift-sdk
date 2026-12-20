import Foundation

public enum ShippingIntegrationOrderStatusTimestampProvenanceEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case reported
    case derived
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.reported, .derived]

    public init(rawValue: String) {
        switch rawValue {
        case "reported": self = .reported
        case "derived": self = .derived
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .reported: return "reported"
        case .derived: return "derived"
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