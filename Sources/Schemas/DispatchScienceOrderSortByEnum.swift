import Foundation

public enum DispatchScienceOrderSortByEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case mirroredAtTimestamp
    case createdAtTimestamp
    case updatedAtTimestamp
    case integrationOrderId
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.mirroredAtTimestamp, .createdAtTimestamp, .updatedAtTimestamp, .integrationOrderId]

    public init(rawValue: String) {
        switch rawValue {
        case "mirrored_at_timestamp": self = .mirroredAtTimestamp
        case "created_at_timestamp": self = .createdAtTimestamp
        case "updated_at_timestamp": self = .updatedAtTimestamp
        case "integration_order_id": self = .integrationOrderId
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .mirroredAtTimestamp: return "mirrored_at_timestamp"
        case .createdAtTimestamp: return "created_at_timestamp"
        case .updatedAtTimestamp: return "updated_at_timestamp"
        case .integrationOrderId: return "integration_order_id"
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