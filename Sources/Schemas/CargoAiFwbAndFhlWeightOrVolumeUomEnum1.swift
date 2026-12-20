import Foundation

public enum CargoAiFwbAndFhlWeightOrVolumeUomEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case k
    case l
    case mc
    case cf
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.k, .l, .mc, .cf]

    public init(rawValue: String) {
        switch rawValue {
        case "K": self = .k
        case "L": self = .l
        case "MC": self = .mc
        case "CF": self = .cf
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .k: return "K"
        case .l: return "L"
        case .mc: return "MC"
        case .cf: return "CF"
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