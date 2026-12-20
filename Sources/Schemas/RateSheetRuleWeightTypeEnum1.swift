import Foundation

public enum RateSheetRuleWeightTypeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case gross
    case chargeable
    case volumetric
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.gross, .chargeable, .volumetric]

    public init(rawValue: String) {
        switch rawValue {
        case "gross": self = .gross
        case "chargeable": self = .chargeable
        case "volumetric": self = .volumetric
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .gross: return "gross"
        case .chargeable: return "chargeable"
        case .volumetric: return "volumetric"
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