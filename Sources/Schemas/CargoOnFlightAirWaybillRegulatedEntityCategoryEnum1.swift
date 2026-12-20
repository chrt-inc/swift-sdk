import Foundation

public enum CargoOnFlightAirWaybillRegulatedEntityCategoryEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case regulatedAgent
    case knownConsignor
    case accountConsignor
    case regulatedCarrier
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.regulatedAgent, .knownConsignor, .accountConsignor, .regulatedCarrier]

    public init(rawValue: String) {
        switch rawValue {
        case "regulated_agent": self = .regulatedAgent
        case "known_consignor": self = .knownConsignor
        case "account_consignor": self = .accountConsignor
        case "regulated_carrier": self = .regulatedCarrier
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .regulatedAgent: return "regulated_agent"
        case .knownConsignor: return "known_consignor"
        case .accountConsignor: return "account_consignor"
        case .regulatedCarrier: return "regulated_carrier"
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