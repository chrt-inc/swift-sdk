import Foundation

public enum FlightLegProvenanceEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case manual
    case cirium
    case flightaware
    case cargoOnFlightBooking
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.manual, .cirium, .flightaware, .cargoOnFlightBooking]

    public init(rawValue: String) {
        switch rawValue {
        case "manual": self = .manual
        case "cirium": self = .cirium
        case "flightaware": self = .flightaware
        case "cargo_on_flight_booking": self = .cargoOnFlightBooking
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .manual: return "manual"
        case .cirium: return "cirium"
        case .flightaware: return "flightaware"
        case .cargoOnFlightBooking: return "cargo_on_flight_booking"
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