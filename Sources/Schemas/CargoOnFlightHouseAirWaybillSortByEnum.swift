import Foundation

public enum CargoOnFlightHouseAirWaybillSortByEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case createdAtTimestamp
    case houseAirWaybillNumber
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.createdAtTimestamp, .houseAirWaybillNumber]

    public init(rawValue: String) {
        switch rawValue {
        case "created_at_timestamp": self = .createdAtTimestamp
        case "house_air_waybill_number": self = .houseAirWaybillNumber
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .createdAtTimestamp: return "created_at_timestamp"
        case .houseAirWaybillNumber: return "house_air_waybill_number"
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