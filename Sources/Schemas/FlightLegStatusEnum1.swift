import Foundation

public enum FlightLegStatusEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case scheduled
    case departedGate
    case inFlight
    case landed
    case arrivedGate
    case cancelled
    case diverted
    case unknown
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.scheduled, .departedGate, .inFlight, .landed, .arrivedGate, .cancelled, .diverted, .unknown]

    public init(rawValue: String) {
        switch rawValue {
        case "scheduled": self = .scheduled
        case "departed_gate": self = .departedGate
        case "in_flight": self = .inFlight
        case "landed": self = .landed
        case "arrived_gate": self = .arrivedGate
        case "cancelled": self = .cancelled
        case "diverted": self = .diverted
        case "unknown": self = .unknown
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .scheduled: return "scheduled"
        case .departedGate: return "departed_gate"
        case .inFlight: return "in_flight"
        case .landed: return "landed"
        case .arrivedGate: return "arrived_gate"
        case .cancelled: return "cancelled"
        case .diverted: return "diverted"
        case .unknown: return "unknown"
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