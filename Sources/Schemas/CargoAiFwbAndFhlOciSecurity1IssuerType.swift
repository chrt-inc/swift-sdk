import Foundation

public enum CargoAiFwbAndFhlOciSecurity1IssuerType: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case ra
    case kc
    case ac
    case rc
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.ra, .kc, .ac, .rc]

    public init(rawValue: String) {
        switch rawValue {
        case "RA": self = .ra
        case "KC": self = .kc
        case "AC": self = .ac
        case "RC": self = .rc
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .ra: return "RA"
        case .kc: return "KC"
        case .ac: return "AC"
        case .rc: return "RC"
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