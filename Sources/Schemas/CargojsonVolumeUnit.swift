import Foundation

public enum CargojsonVolumeUnit: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case cubicCentimetre
    case cubicFoot
    case cubicInch
    case cubicMetre
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.cubicCentimetre, .cubicFoot, .cubicInch, .cubicMetre]

    public init(rawValue: String) {
        switch rawValue {
        case "CUBIC_CENTIMETRE": self = .cubicCentimetre
        case "CUBIC_FOOT": self = .cubicFoot
        case "CUBIC_INCH": self = .cubicInch
        case "CUBIC_METRE": self = .cubicMetre
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .cubicCentimetre: return "CUBIC_CENTIMETRE"
        case .cubicFoot: return "CUBIC_FOOT"
        case .cubicInch: return "CUBIC_INCH"
        case .cubicMetre: return "CUBIC_METRE"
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