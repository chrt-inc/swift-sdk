import Foundation

public enum ShippingIntegrationOrderSortByEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case orderedAtTimestamp
    case completedAtTimestamp
    case lastMirroredAtTimestamp
    case firstMirroredAtTimestamp
    case status
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.orderedAtTimestamp, .completedAtTimestamp, .lastMirroredAtTimestamp, .firstMirroredAtTimestamp, .status]

    public init(rawValue: String) {
        switch rawValue {
        case "ordered_at_timestamp": self = .orderedAtTimestamp
        case "completed_at_timestamp": self = .completedAtTimestamp
        case "last_mirrored_at_timestamp": self = .lastMirroredAtTimestamp
        case "first_mirrored_at_timestamp": self = .firstMirroredAtTimestamp
        case "status": self = .status
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .orderedAtTimestamp: return "ordered_at_timestamp"
        case .completedAtTimestamp: return "completed_at_timestamp"
        case .lastMirroredAtTimestamp: return "last_mirrored_at_timestamp"
        case .firstMirroredAtTimestamp: return "first_mirrored_at_timestamp"
        case .status: return "status"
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