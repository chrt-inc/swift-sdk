import Foundation

public enum RateSheetRuleWeightUnitEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case lb
    case kg
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.lb, .kg]

    public init(rawValue: String) {
        switch rawValue {
        case "lb": self = .lb
        case "kg": self = .kg
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .lb: return "lb"
        case .kg: return "kg"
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