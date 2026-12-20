import Foundation

public enum ShippingIntegrationOrderMilestoneEventTypeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case arrivedPickup
    case pickedUp
    case departedPickup
    case arrivedDelivery
    case delivered
    case podCaptured
    case cancelled
    case failedAttempt
    case onHold
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.arrivedPickup, .pickedUp, .departedPickup, .arrivedDelivery, .delivered, .podCaptured, .cancelled, .failedAttempt, .onHold]

    public init(rawValue: String) {
        switch rawValue {
        case "arrived_pickup": self = .arrivedPickup
        case "picked_up": self = .pickedUp
        case "departed_pickup": self = .departedPickup
        case "arrived_delivery": self = .arrivedDelivery
        case "delivered": self = .delivered
        case "pod_captured": self = .podCaptured
        case "cancelled": self = .cancelled
        case "failed_attempt": self = .failedAttempt
        case "on_hold": self = .onHold
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .arrivedPickup: return "arrived_pickup"
        case .pickedUp: return "picked_up"
        case .departedPickup: return "departed_pickup"
        case .arrivedDelivery: return "arrived_delivery"
        case .delivered: return "delivered"
        case .podCaptured: return "pod_captured"
        case .cancelled: return "cancelled"
        case .failedAttempt: return "failed_attempt"
        case .onHold: return "on_hold"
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