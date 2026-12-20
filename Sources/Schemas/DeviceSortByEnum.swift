import Foundation

public enum DeviceSortByEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case registeredAtTimestamp
    case lastSeenAtTimestamp
    case firstSeenAtTimestamp
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.registeredAtTimestamp, .lastSeenAtTimestamp, .firstSeenAtTimestamp]

    public init(rawValue: String) {
        switch rawValue {
        case "registered_at_timestamp": self = .registeredAtTimestamp
        case "last_seen_at_timestamp": self = .lastSeenAtTimestamp
        case "first_seen_at_timestamp": self = .firstSeenAtTimestamp
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .registeredAtTimestamp: return "registered_at_timestamp"
        case .lastSeenAtTimestamp: return "last_seen_at_timestamp"
        case .firstSeenAtTimestamp: return "first_seen_at_timestamp"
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