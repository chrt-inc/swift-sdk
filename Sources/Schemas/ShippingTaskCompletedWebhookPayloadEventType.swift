import Foundation

/// The granular task completion event that occurred
public enum ShippingTaskCompletedWebhookPayloadEventType: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case shippingTaskCompletedChrtGroundProviderPickup
    case shippingTaskCompletedChrtGroundProviderDeliver
    case shippingTaskCompletedChrtGroundProviderRecoverFromAirline
    case shippingTaskCompletedChrtGroundProviderTenderToAirline
    case shippingTaskCompletedChrtGroundProviderRecoverFromOceanTerminal
    case shippingTaskCompletedChrtGroundProviderTenderToOceanTerminal
    case shippingTaskCompletedChrtGroundProviderConsolidate
    case shippingTaskCompletedChrtGroundProviderHold
    case shippingTaskCompletedChrtGroundProviderOther
    case shippingTaskCompletedCargoOnFlightCargoReceivedByAirline
    case shippingTaskCompletedCargoOnFlightCargoManifested
    case shippingTaskCompletedCargoOnFlightCargoLoadedOntoFlight
    case shippingTaskCompletedCargoOnFlightFlightDeparted
    case shippingTaskCompletedCargoOnFlightFlightArrived
    case shippingTaskCompletedCargoOnFlightCargoOffloadedFromFlight
    case shippingTaskCompletedCargoOnFlightCargoClearedCustoms
    case shippingTaskCompletedCargoOnFlightCargoReadyForRecovery
    case shippingTaskCompletedCargoOnFlightCargoRecovered
    case shippingTaskCompletedCargoOnVesselGatedInFull
    case shippingTaskCompletedCargoOnVesselLoadedOntoVessel
    case shippingTaskCompletedCargoOnVesselVesselDeparted
    case shippingTaskCompletedCargoOnVesselVesselArrived
    case shippingTaskCompletedCargoOnVesselDischargedFromVessel
    case shippingTaskCompletedCargoOnVesselAvailableForPickup
    case shippingTaskCompletedCargoOnVesselGatedOutFull
    case shippingTaskCompletedObcCargoPickedUp
    case shippingTaskCompletedObcCourierThruSecurity
    case shippingTaskCompletedObcCourierBoardedFlight
    case shippingTaskCompletedObcCourierDeboardedFlight
    case shippingTaskCompletedObcCourierClearedCustoms
    case shippingTaskCompletedObcCargoDelivered
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.shippingTaskCompletedChrtGroundProviderPickup, .shippingTaskCompletedChrtGroundProviderDeliver, .shippingTaskCompletedChrtGroundProviderRecoverFromAirline, .shippingTaskCompletedChrtGroundProviderTenderToAirline, .shippingTaskCompletedChrtGroundProviderRecoverFromOceanTerminal, .shippingTaskCompletedChrtGroundProviderTenderToOceanTerminal, .shippingTaskCompletedChrtGroundProviderConsolidate, .shippingTaskCompletedChrtGroundProviderHold, .shippingTaskCompletedChrtGroundProviderOther, .shippingTaskCompletedCargoOnFlightCargoReceivedByAirline, .shippingTaskCompletedCargoOnFlightCargoManifested, .shippingTaskCompletedCargoOnFlightCargoLoadedOntoFlight, .shippingTaskCompletedCargoOnFlightFlightDeparted, .shippingTaskCompletedCargoOnFlightFlightArrived, .shippingTaskCompletedCargoOnFlightCargoOffloadedFromFlight, .shippingTaskCompletedCargoOnFlightCargoClearedCustoms, .shippingTaskCompletedCargoOnFlightCargoReadyForRecovery, .shippingTaskCompletedCargoOnFlightCargoRecovered, .shippingTaskCompletedCargoOnVesselGatedInFull, .shippingTaskCompletedCargoOnVesselLoadedOntoVessel, .shippingTaskCompletedCargoOnVesselVesselDeparted, .shippingTaskCompletedCargoOnVesselVesselArrived, .shippingTaskCompletedCargoOnVesselDischargedFromVessel, .shippingTaskCompletedCargoOnVesselAvailableForPickup, .shippingTaskCompletedCargoOnVesselGatedOutFull, .shippingTaskCompletedObcCargoPickedUp, .shippingTaskCompletedObcCourierThruSecurity, .shippingTaskCompletedObcCourierBoardedFlight, .shippingTaskCompletedObcCourierDeboardedFlight, .shippingTaskCompletedObcCourierClearedCustoms, .shippingTaskCompletedObcCargoDelivered]

    public init(rawValue: String) {
        switch rawValue {
        case "shipping.task.completed.chrt_ground_provider__pickup": self = .shippingTaskCompletedChrtGroundProviderPickup
        case "shipping.task.completed.chrt_ground_provider__deliver": self = .shippingTaskCompletedChrtGroundProviderDeliver
        case "shipping.task.completed.chrt_ground_provider__recover_from_airline": self = .shippingTaskCompletedChrtGroundProviderRecoverFromAirline
        case "shipping.task.completed.chrt_ground_provider__tender_to_airline": self = .shippingTaskCompletedChrtGroundProviderTenderToAirline
        case "shipping.task.completed.chrt_ground_provider__recover_from_ocean_terminal": self = .shippingTaskCompletedChrtGroundProviderRecoverFromOceanTerminal
        case "shipping.task.completed.chrt_ground_provider__tender_to_ocean_terminal": self = .shippingTaskCompletedChrtGroundProviderTenderToOceanTerminal
        case "shipping.task.completed.chrt_ground_provider__consolidate": self = .shippingTaskCompletedChrtGroundProviderConsolidate
        case "shipping.task.completed.chrt_ground_provider__hold": self = .shippingTaskCompletedChrtGroundProviderHold
        case "shipping.task.completed.chrt_ground_provider__other": self = .shippingTaskCompletedChrtGroundProviderOther
        case "shipping.task.completed.cargo_on_flight__cargo_received_by_airline": self = .shippingTaskCompletedCargoOnFlightCargoReceivedByAirline
        case "shipping.task.completed.cargo_on_flight__cargo_manifested": self = .shippingTaskCompletedCargoOnFlightCargoManifested
        case "shipping.task.completed.cargo_on_flight__cargo_loaded_onto_flight": self = .shippingTaskCompletedCargoOnFlightCargoLoadedOntoFlight
        case "shipping.task.completed.cargo_on_flight__flight_departed": self = .shippingTaskCompletedCargoOnFlightFlightDeparted
        case "shipping.task.completed.cargo_on_flight__flight_arrived": self = .shippingTaskCompletedCargoOnFlightFlightArrived
        case "shipping.task.completed.cargo_on_flight__cargo_offloaded_from_flight": self = .shippingTaskCompletedCargoOnFlightCargoOffloadedFromFlight
        case "shipping.task.completed.cargo_on_flight__cargo_cleared_customs": self = .shippingTaskCompletedCargoOnFlightCargoClearedCustoms
        case "shipping.task.completed.cargo_on_flight__cargo_ready_for_recovery": self = .shippingTaskCompletedCargoOnFlightCargoReadyForRecovery
        case "shipping.task.completed.cargo_on_flight__cargo_recovered": self = .shippingTaskCompletedCargoOnFlightCargoRecovered
        case "shipping.task.completed.cargo_on_vessel__gated_in_full": self = .shippingTaskCompletedCargoOnVesselGatedInFull
        case "shipping.task.completed.cargo_on_vessel__loaded_onto_vessel": self = .shippingTaskCompletedCargoOnVesselLoadedOntoVessel
        case "shipping.task.completed.cargo_on_vessel__vessel_departed": self = .shippingTaskCompletedCargoOnVesselVesselDeparted
        case "shipping.task.completed.cargo_on_vessel__vessel_arrived": self = .shippingTaskCompletedCargoOnVesselVesselArrived
        case "shipping.task.completed.cargo_on_vessel__discharged_from_vessel": self = .shippingTaskCompletedCargoOnVesselDischargedFromVessel
        case "shipping.task.completed.cargo_on_vessel__available_for_pickup": self = .shippingTaskCompletedCargoOnVesselAvailableForPickup
        case "shipping.task.completed.cargo_on_vessel__gated_out_full": self = .shippingTaskCompletedCargoOnVesselGatedOutFull
        case "shipping.task.completed.obc__cargo_picked_up": self = .shippingTaskCompletedObcCargoPickedUp
        case "shipping.task.completed.obc__courier_thru_security": self = .shippingTaskCompletedObcCourierThruSecurity
        case "shipping.task.completed.obc__courier_boarded_flight": self = .shippingTaskCompletedObcCourierBoardedFlight
        case "shipping.task.completed.obc__courier_deboarded_flight": self = .shippingTaskCompletedObcCourierDeboardedFlight
        case "shipping.task.completed.obc__courier_cleared_customs": self = .shippingTaskCompletedObcCourierClearedCustoms
        case "shipping.task.completed.obc__cargo_delivered": self = .shippingTaskCompletedObcCargoDelivered
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .shippingTaskCompletedChrtGroundProviderPickup: return "shipping.task.completed.chrt_ground_provider__pickup"
        case .shippingTaskCompletedChrtGroundProviderDeliver: return "shipping.task.completed.chrt_ground_provider__deliver"
        case .shippingTaskCompletedChrtGroundProviderRecoverFromAirline: return "shipping.task.completed.chrt_ground_provider__recover_from_airline"
        case .shippingTaskCompletedChrtGroundProviderTenderToAirline: return "shipping.task.completed.chrt_ground_provider__tender_to_airline"
        case .shippingTaskCompletedChrtGroundProviderRecoverFromOceanTerminal: return "shipping.task.completed.chrt_ground_provider__recover_from_ocean_terminal"
        case .shippingTaskCompletedChrtGroundProviderTenderToOceanTerminal: return "shipping.task.completed.chrt_ground_provider__tender_to_ocean_terminal"
        case .shippingTaskCompletedChrtGroundProviderConsolidate: return "shipping.task.completed.chrt_ground_provider__consolidate"
        case .shippingTaskCompletedChrtGroundProviderHold: return "shipping.task.completed.chrt_ground_provider__hold"
        case .shippingTaskCompletedChrtGroundProviderOther: return "shipping.task.completed.chrt_ground_provider__other"
        case .shippingTaskCompletedCargoOnFlightCargoReceivedByAirline: return "shipping.task.completed.cargo_on_flight__cargo_received_by_airline"
        case .shippingTaskCompletedCargoOnFlightCargoManifested: return "shipping.task.completed.cargo_on_flight__cargo_manifested"
        case .shippingTaskCompletedCargoOnFlightCargoLoadedOntoFlight: return "shipping.task.completed.cargo_on_flight__cargo_loaded_onto_flight"
        case .shippingTaskCompletedCargoOnFlightFlightDeparted: return "shipping.task.completed.cargo_on_flight__flight_departed"
        case .shippingTaskCompletedCargoOnFlightFlightArrived: return "shipping.task.completed.cargo_on_flight__flight_arrived"
        case .shippingTaskCompletedCargoOnFlightCargoOffloadedFromFlight: return "shipping.task.completed.cargo_on_flight__cargo_offloaded_from_flight"
        case .shippingTaskCompletedCargoOnFlightCargoClearedCustoms: return "shipping.task.completed.cargo_on_flight__cargo_cleared_customs"
        case .shippingTaskCompletedCargoOnFlightCargoReadyForRecovery: return "shipping.task.completed.cargo_on_flight__cargo_ready_for_recovery"
        case .shippingTaskCompletedCargoOnFlightCargoRecovered: return "shipping.task.completed.cargo_on_flight__cargo_recovered"
        case .shippingTaskCompletedCargoOnVesselGatedInFull: return "shipping.task.completed.cargo_on_vessel__gated_in_full"
        case .shippingTaskCompletedCargoOnVesselLoadedOntoVessel: return "shipping.task.completed.cargo_on_vessel__loaded_onto_vessel"
        case .shippingTaskCompletedCargoOnVesselVesselDeparted: return "shipping.task.completed.cargo_on_vessel__vessel_departed"
        case .shippingTaskCompletedCargoOnVesselVesselArrived: return "shipping.task.completed.cargo_on_vessel__vessel_arrived"
        case .shippingTaskCompletedCargoOnVesselDischargedFromVessel: return "shipping.task.completed.cargo_on_vessel__discharged_from_vessel"
        case .shippingTaskCompletedCargoOnVesselAvailableForPickup: return "shipping.task.completed.cargo_on_vessel__available_for_pickup"
        case .shippingTaskCompletedCargoOnVesselGatedOutFull: return "shipping.task.completed.cargo_on_vessel__gated_out_full"
        case .shippingTaskCompletedObcCargoPickedUp: return "shipping.task.completed.obc__cargo_picked_up"
        case .shippingTaskCompletedObcCourierThruSecurity: return "shipping.task.completed.obc__courier_thru_security"
        case .shippingTaskCompletedObcCourierBoardedFlight: return "shipping.task.completed.obc__courier_boarded_flight"
        case .shippingTaskCompletedObcCourierDeboardedFlight: return "shipping.task.completed.obc__courier_deboarded_flight"
        case .shippingTaskCompletedObcCourierClearedCustoms: return "shipping.task.completed.obc__courier_cleared_customs"
        case .shippingTaskCompletedObcCargoDelivered: return "shipping.task.completed.obc__cargo_delivered"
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