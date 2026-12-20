import Foundation

public enum CargoOnFlightAirWaybillSecurityStatusEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case spx
    case sco
    case shr
    case nsc
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.spx, .sco, .shr, .nsc]

    public init(rawValue: String) {
        switch rawValue {
        case "SPX": self = .spx
        case "SCO": self = .sco
        case "SHR": self = .shr
        case "NSC": self = .nsc
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .spx: return "SPX"
        case .sco: return "SCO"
        case .shr: return "SHR"
        case .nsc: return "NSC"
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