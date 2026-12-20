import Foundation

public enum ChrtGroundProviderTaskActionEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case chrtGroundProviderPickup
    case chrtGroundProviderDeliver
    case chrtGroundProviderRecoverFromAirline
    case chrtGroundProviderTenderToAirline
    case chrtGroundProviderRecoverFromOceanTerminal
    case chrtGroundProviderTenderToOceanTerminal
    case chrtGroundProviderConsolidate
    case chrtGroundProviderHold
    case chrtGroundProviderOther
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.chrtGroundProviderPickup, .chrtGroundProviderDeliver, .chrtGroundProviderRecoverFromAirline, .chrtGroundProviderTenderToAirline, .chrtGroundProviderRecoverFromOceanTerminal, .chrtGroundProviderTenderToOceanTerminal, .chrtGroundProviderConsolidate, .chrtGroundProviderHold, .chrtGroundProviderOther]

    public init(rawValue: String) {
        switch rawValue {
        case "chrt_ground_provider__pickup": self = .chrtGroundProviderPickup
        case "chrt_ground_provider__deliver": self = .chrtGroundProviderDeliver
        case "chrt_ground_provider__recover_from_airline": self = .chrtGroundProviderRecoverFromAirline
        case "chrt_ground_provider__tender_to_airline": self = .chrtGroundProviderTenderToAirline
        case "chrt_ground_provider__recover_from_ocean_terminal": self = .chrtGroundProviderRecoverFromOceanTerminal
        case "chrt_ground_provider__tender_to_ocean_terminal": self = .chrtGroundProviderTenderToOceanTerminal
        case "chrt_ground_provider__consolidate": self = .chrtGroundProviderConsolidate
        case "chrt_ground_provider__hold": self = .chrtGroundProviderHold
        case "chrt_ground_provider__other": self = .chrtGroundProviderOther
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .chrtGroundProviderPickup: return "chrt_ground_provider__pickup"
        case .chrtGroundProviderDeliver: return "chrt_ground_provider__deliver"
        case .chrtGroundProviderRecoverFromAirline: return "chrt_ground_provider__recover_from_airline"
        case .chrtGroundProviderTenderToAirline: return "chrt_ground_provider__tender_to_airline"
        case .chrtGroundProviderRecoverFromOceanTerminal: return "chrt_ground_provider__recover_from_ocean_terminal"
        case .chrtGroundProviderTenderToOceanTerminal: return "chrt_ground_provider__tender_to_ocean_terminal"
        case .chrtGroundProviderConsolidate: return "chrt_ground_provider__consolidate"
        case .chrtGroundProviderHold: return "chrt_ground_provider__hold"
        case .chrtGroundProviderOther: return "chrt_ground_provider__other"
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