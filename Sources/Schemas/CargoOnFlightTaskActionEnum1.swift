import Foundation

public enum CargoOnFlightTaskActionEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case cargoOnFlightCargoReceivedByAirline
    case cargoOnFlightCargoManifested
    case cargoOnFlightCargoLoadedOntoFlight
    case cargoOnFlightFlightDeparted
    case cargoOnFlightFlightArrived
    case cargoOnFlightCargoOffloadedFromFlight
    case cargoOnFlightCargoClearedCustoms
    case cargoOnFlightCargoReadyForRecovery
    case cargoOnFlightCargoRecovered
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.cargoOnFlightCargoReceivedByAirline, .cargoOnFlightCargoManifested, .cargoOnFlightCargoLoadedOntoFlight, .cargoOnFlightFlightDeparted, .cargoOnFlightFlightArrived, .cargoOnFlightCargoOffloadedFromFlight, .cargoOnFlightCargoClearedCustoms, .cargoOnFlightCargoReadyForRecovery, .cargoOnFlightCargoRecovered]

    public init(rawValue: String) {
        switch rawValue {
        case "cargo_on_flight__cargo_received_by_airline": self = .cargoOnFlightCargoReceivedByAirline
        case "cargo_on_flight__cargo_manifested": self = .cargoOnFlightCargoManifested
        case "cargo_on_flight__cargo_loaded_onto_flight": self = .cargoOnFlightCargoLoadedOntoFlight
        case "cargo_on_flight__flight_departed": self = .cargoOnFlightFlightDeparted
        case "cargo_on_flight__flight_arrived": self = .cargoOnFlightFlightArrived
        case "cargo_on_flight__cargo_offloaded_from_flight": self = .cargoOnFlightCargoOffloadedFromFlight
        case "cargo_on_flight__cargo_cleared_customs": self = .cargoOnFlightCargoClearedCustoms
        case "cargo_on_flight__cargo_ready_for_recovery": self = .cargoOnFlightCargoReadyForRecovery
        case "cargo_on_flight__cargo_recovered": self = .cargoOnFlightCargoRecovered
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .cargoOnFlightCargoReceivedByAirline: return "cargo_on_flight__cargo_received_by_airline"
        case .cargoOnFlightCargoManifested: return "cargo_on_flight__cargo_manifested"
        case .cargoOnFlightCargoLoadedOntoFlight: return "cargo_on_flight__cargo_loaded_onto_flight"
        case .cargoOnFlightFlightDeparted: return "cargo_on_flight__flight_departed"
        case .cargoOnFlightFlightArrived: return "cargo_on_flight__flight_arrived"
        case .cargoOnFlightCargoOffloadedFromFlight: return "cargo_on_flight__cargo_offloaded_from_flight"
        case .cargoOnFlightCargoClearedCustoms: return "cargo_on_flight__cargo_cleared_customs"
        case .cargoOnFlightCargoReadyForRecovery: return "cargo_on_flight__cargo_ready_for_recovery"
        case .cargoOnFlightCargoRecovered: return "cargo_on_flight__cargo_recovered"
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