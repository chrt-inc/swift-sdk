import Foundation

public enum CargoOnFlightBookingSearchResultSortByEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case departure
    case latestAcceptance
    case price
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.departure, .latestAcceptance, .price]

    public init(rawValue: String) {
        switch rawValue {
        case "departure": self = .departure
        case "latest_acceptance": self = .latestAcceptance
        case "price": self = .price
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .departure: return "departure"
        case .latestAcceptance: return "latest_acceptance"
        case .price: return "price"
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