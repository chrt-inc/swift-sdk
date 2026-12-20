import Foundation

/// Java source calls this LengthUnit; we use DimensionUnit since it
/// describes all three axes (length, width, height) in CargojsonDimensions.
public enum CargojsonDimensionUnit: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case centimetre
    case decimetre
    case foot
    case inch
    case metre
    case millimetre
    case yard
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.centimetre, .decimetre, .foot, .inch, .metre, .millimetre, .yard]

    public init(rawValue: String) {
        switch rawValue {
        case "CENTIMETRE": self = .centimetre
        case "DECIMETRE": self = .decimetre
        case "FOOT": self = .foot
        case "INCH": self = .inch
        case "METRE": self = .metre
        case "MILLIMETRE": self = .millimetre
        case "YARD": self = .yard
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .centimetre: return "CENTIMETRE"
        case .decimetre: return "DECIMETRE"
        case .foot: return "FOOT"
        case .inch: return "INCH"
        case .metre: return "METRE"
        case .millimetre: return "MILLIMETRE"
        case .yard: return "YARD"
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