import Foundation

public enum OrderEventSystemActorEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case shippingStateSync
    case temporalWorkflow
    case shippingIntegrationSync
    case flightTracker
    case geofenceTracker
    case orderSchedule
    case systemAutomation
    case cargoOnFlightIntegrationSync
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.shippingStateSync, .temporalWorkflow, .shippingIntegrationSync, .flightTracker, .geofenceTracker, .orderSchedule, .systemAutomation, .cargoOnFlightIntegrationSync]

    public init(rawValue: String) {
        switch rawValue {
        case "shipping_state_sync": self = .shippingStateSync
        case "temporal_workflow": self = .temporalWorkflow
        case "shipping_integration_sync": self = .shippingIntegrationSync
        case "flight_tracker": self = .flightTracker
        case "geofence_tracker": self = .geofenceTracker
        case "order_schedule": self = .orderSchedule
        case "system_automation": self = .systemAutomation
        case "cargo_on_flight_integration_sync": self = .cargoOnFlightIntegrationSync
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .shippingStateSync: return "shipping_state_sync"
        case .temporalWorkflow: return "temporal_workflow"
        case .shippingIntegrationSync: return "shipping_integration_sync"
        case .flightTracker: return "flight_tracker"
        case .geofenceTracker: return "geofence_tracker"
        case .orderSchedule: return "order_schedule"
        case .systemAutomation: return "system_automation"
        case .cargoOnFlightIntegrationSync: return "cargo_on_flight_integration_sync"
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