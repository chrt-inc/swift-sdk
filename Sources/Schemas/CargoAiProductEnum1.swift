import Foundation

public enum CargoAiProductEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case gcr
    case pharm
    case fresh
    case avi
    case humLho
    case valVun
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.gcr, .pharm, .fresh, .avi, .humLho, .valVun]

    public init(rawValue: String) {
        switch rawValue {
        case "GCR": self = .gcr
        case "PHARM": self = .pharm
        case "FRESH": self = .fresh
        case "AVI": self = .avi
        case "HUM/LHO": self = .humLho
        case "VAL/VUN": self = .valVun
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .gcr: return "GCR"
        case .pharm: return "PHARM"
        case .fresh: return "FRESH"
        case .avi: return "AVI"
        case .humLho: return "HUM/LHO"
        case .valVun: return "VAL/VUN"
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