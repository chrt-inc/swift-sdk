import Foundation

public enum AirCanadaProductEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case afr
    case ppr
    case sfx
    case pps
    case ppp
    case afh
    case pfh
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.afr, .ppr, .sfx, .pps, .ppp, .afh, .pfh]

    public init(rawValue: String) {
        switch rawValue {
        case "AFR": self = .afr
        case "PPR": self = .ppr
        case "SFX": self = .sfx
        case "PPS": self = .pps
        case "PPP": self = .ppp
        case "AFH": self = .afh
        case "PFH": self = .pfh
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .afr: return "AFR"
        case .ppr: return "PPR"
        case .sfx: return "SFX"
        case .pps: return "PPS"
        case .ppp: return "PPP"
        case .afh: return "AFH"
        case .pfh: return "PFH"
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