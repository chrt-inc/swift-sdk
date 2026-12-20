import Foundation

public enum AirWaybillStockNumberSortByEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case awbNumber
    case statusChangedAtTimestamp
    case createdAtTimestamp
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.awbNumber, .statusChangedAtTimestamp, .createdAtTimestamp]

    public init(rawValue: String) {
        switch rawValue {
        case "awb_number": self = .awbNumber
        case "status_changed_at_timestamp": self = .statusChangedAtTimestamp
        case "created_at_timestamp": self = .createdAtTimestamp
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .awbNumber: return "awb_number"
        case .statusChangedAtTimestamp: return "status_changed_at_timestamp"
        case .createdAtTimestamp: return "created_at_timestamp"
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