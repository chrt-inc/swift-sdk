import Foundation

public enum TiveShipmentSortByEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case chrtCreatedAtTimestamp
    case chrtUpdatedAtTimestamp
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.chrtCreatedAtTimestamp, .chrtUpdatedAtTimestamp]

    public init(rawValue: String) {
        switch rawValue {
        case "chrt_created_at_timestamp": self = .chrtCreatedAtTimestamp
        case "chrt_updated_at_timestamp": self = .chrtUpdatedAtTimestamp
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .chrtCreatedAtTimestamp: return "chrt_created_at_timestamp"
        case .chrtUpdatedAtTimestamp: return "chrt_updated_at_timestamp"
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