import Foundation

public enum CargoOnFlightIntegrationEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case airCanada
    case cargoai
    case manual
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.airCanada, .cargoai, .manual]

    public init(rawValue: String) {
        switch rawValue {
        case "air_canada": self = .airCanada
        case "cargoai": self = .cargoai
        case "manual": self = .manual
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .airCanada: return "air_canada"
        case .cargoai: return "cargoai"
        case .manual: return "manual"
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