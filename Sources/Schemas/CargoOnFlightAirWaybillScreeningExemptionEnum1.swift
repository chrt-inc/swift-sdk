import Foundation

public enum CargoOnFlightAirWaybillScreeningExemptionEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case smus
    case mail
    case biom
    case dipl
    case lfsm
    case nucl
    case trns
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.smus, .mail, .biom, .dipl, .lfsm, .nucl, .trns]

    public init(rawValue: String) {
        switch rawValue {
        case "SMUS": self = .smus
        case "MAIL": self = .mail
        case "BIOM": self = .biom
        case "DIPL": self = .dipl
        case "LFSM": self = .lfsm
        case "NUCL": self = .nucl
        case "TRNS": self = .trns
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .smus: return "SMUS"
        case .mail: return "MAIL"
        case .biom: return "BIOM"
        case .dipl: return "DIPL"
        case .lfsm: return "LFSM"
        case .nucl: return "NUCL"
        case .trns: return "TRNS"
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