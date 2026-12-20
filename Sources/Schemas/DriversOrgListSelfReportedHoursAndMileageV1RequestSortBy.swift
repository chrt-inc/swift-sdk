import Foundation

public enum DriversOrgListSelfReportedHoursAndMileageV1RequestSortBy: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case date
    case driverId
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.date, .driverId]

    public init(rawValue: String) {
        switch rawValue {
        case "date": self = .date
        case "driver_id": self = .driverId
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .date: return "date"
        case .driverId: return "driver_id"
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