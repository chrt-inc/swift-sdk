import Foundation

/// https://github.com/champ-cargosystems-gmbh/cargojson.champ.aero/blob/master/src/main/java/aero/champ/cargojson/airwaybill/EntitlementCode.java
public enum CargojsonEntitlementCode: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case agent
    case carrier
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.agent, .carrier]

    public init(rawValue: String) {
        switch rawValue {
        case "Agent": self = .agent
        case "Carrier": self = .carrier
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .agent: return "Agent"
        case .carrier: return "Carrier"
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