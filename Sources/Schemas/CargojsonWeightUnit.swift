import Foundation

public enum CargojsonWeightUnit: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case kilogram
    case pound
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.kilogram, .pound]

    public init(rawValue: String) {
        switch rawValue {
        case "KILOGRAM": self = .kilogram
        case "POUND": self = .pound
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .kilogram: return "KILOGRAM"
        case .pound: return "POUND"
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