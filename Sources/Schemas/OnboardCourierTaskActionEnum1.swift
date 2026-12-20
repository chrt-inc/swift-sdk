import Foundation

public enum OnboardCourierTaskActionEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case obcCargoPickedUp
    case obcCourierThruSecurity
    case obcCourierBoardedFlight
    case obcCourierDeboardedFlight
    case obcCourierClearedCustoms
    case obcCargoDelivered
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.obcCargoPickedUp, .obcCourierThruSecurity, .obcCourierBoardedFlight, .obcCourierDeboardedFlight, .obcCourierClearedCustoms, .obcCargoDelivered]

    public init(rawValue: String) {
        switch rawValue {
        case "obc__cargo_picked_up": self = .obcCargoPickedUp
        case "obc__courier_thru_security": self = .obcCourierThruSecurity
        case "obc__courier_boarded_flight": self = .obcCourierBoardedFlight
        case "obc__courier_deboarded_flight": self = .obcCourierDeboardedFlight
        case "obc__courier_cleared_customs": self = .obcCourierClearedCustoms
        case "obc__cargo_delivered": self = .obcCargoDelivered
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .obcCargoPickedUp: return "obc__cargo_picked_up"
        case .obcCourierThruSecurity: return "obc__courier_thru_security"
        case .obcCourierBoardedFlight: return "obc__courier_boarded_flight"
        case .obcCourierDeboardedFlight: return "obc__courier_deboarded_flight"
        case .obcCourierClearedCustoms: return "obc__courier_cleared_customs"
        case .obcCargoDelivered: return "obc__cargo_delivered"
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