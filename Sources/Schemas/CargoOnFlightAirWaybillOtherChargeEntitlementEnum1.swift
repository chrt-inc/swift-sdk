import Foundation

public enum CargoOnFlightAirWaybillOtherChargeEntitlementEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case dueAgent
    case dueCarrier
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.dueAgent, .dueCarrier]

    public init(rawValue: String) {
        switch rawValue {
        case "due_agent": self = .dueAgent
        case "due_carrier": self = .dueCarrier
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .dueAgent: return "due_agent"
        case .dueCarrier: return "due_carrier"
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