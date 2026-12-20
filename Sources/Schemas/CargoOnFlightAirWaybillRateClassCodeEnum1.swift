import Foundation

/// IATA rate class codes, e.g. M minimum, N normal, Q quantity, C specific commodity.
public enum CargoOnFlightAirWaybillRateClassCodeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case b
    case c
    case e
    case k
    case m
    case n
    case p
    case q
    case r
    case s
    case u
    case x
    case y
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.b, .c, .e, .k, .m, .n, .p, .q, .r, .s, .u, .x, .y]

    public init(rawValue: String) {
        switch rawValue {
        case "B": self = .b
        case "C": self = .c
        case "E": self = .e
        case "K": self = .k
        case "M": self = .m
        case "N": self = .n
        case "P": self = .p
        case "Q": self = .q
        case "R": self = .r
        case "S": self = .s
        case "U": self = .u
        case "X": self = .x
        case "Y": self = .y
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .b: return "B"
        case .c: return "C"
        case .e: return "E"
        case .k: return "K"
        case .m: return "M"
        case .n: return "N"
        case .p: return "P"
        case .q: return "Q"
        case .r: return "R"
        case .s: return "S"
        case .u: return "U"
        case .x: return "X"
        case .y: return "Y"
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