import Foundation

public enum CargoOnVesselTaskActionEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case cargoOnVesselGatedInFull
    case cargoOnVesselLoadedOntoVessel
    case cargoOnVesselVesselDeparted
    case cargoOnVesselVesselArrived
    case cargoOnVesselDischargedFromVessel
    case cargoOnVesselAvailableForPickup
    case cargoOnVesselGatedOutFull
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.cargoOnVesselGatedInFull, .cargoOnVesselLoadedOntoVessel, .cargoOnVesselVesselDeparted, .cargoOnVesselVesselArrived, .cargoOnVesselDischargedFromVessel, .cargoOnVesselAvailableForPickup, .cargoOnVesselGatedOutFull]

    public init(rawValue: String) {
        switch rawValue {
        case "cargo_on_vessel__gated_in_full": self = .cargoOnVesselGatedInFull
        case "cargo_on_vessel__loaded_onto_vessel": self = .cargoOnVesselLoadedOntoVessel
        case "cargo_on_vessel__vessel_departed": self = .cargoOnVesselVesselDeparted
        case "cargo_on_vessel__vessel_arrived": self = .cargoOnVesselVesselArrived
        case "cargo_on_vessel__discharged_from_vessel": self = .cargoOnVesselDischargedFromVessel
        case "cargo_on_vessel__available_for_pickup": self = .cargoOnVesselAvailableForPickup
        case "cargo_on_vessel__gated_out_full": self = .cargoOnVesselGatedOutFull
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .cargoOnVesselGatedInFull: return "cargo_on_vessel__gated_in_full"
        case .cargoOnVesselLoadedOntoVessel: return "cargo_on_vessel__loaded_onto_vessel"
        case .cargoOnVesselVesselDeparted: return "cargo_on_vessel__vessel_departed"
        case .cargoOnVesselVesselArrived: return "cargo_on_vessel__vessel_arrived"
        case .cargoOnVesselDischargedFromVessel: return "cargo_on_vessel__discharged_from_vessel"
        case .cargoOnVesselAvailableForPickup: return "cargo_on_vessel__available_for_pickup"
        case .cargoOnVesselGatedOutFull: return "cargo_on_vessel__gated_out_full"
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