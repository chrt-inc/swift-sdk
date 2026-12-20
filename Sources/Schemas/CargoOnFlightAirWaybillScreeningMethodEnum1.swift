import Foundation

public enum CargoOnFlightAirWaybillScreeningMethodEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case phs
    case vck
    case xry
    case eds
    case res
    case frd
    case vpt
    case prt
    case mde
    case sim
    case aom
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.phs, .vck, .xry, .eds, .res, .frd, .vpt, .prt, .mde, .sim, .aom]

    public init(rawValue: String) {
        switch rawValue {
        case "PHS": self = .phs
        case "VCK": self = .vck
        case "XRY": self = .xry
        case "EDS": self = .eds
        case "RES": self = .res
        case "FRD": self = .frd
        case "VPT": self = .vpt
        case "PRT": self = .prt
        case "MDE": self = .mde
        case "SIM": self = .sim
        case "AOM": self = .aom
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .phs: return "PHS"
        case .vck: return "VCK"
        case .xry: return "XRY"
        case .eds: return "EDS"
        case .res: return "RES"
        case .frd: return "FRD"
        case .vpt: return "VPT"
        case .prt: return "PRT"
        case .mde: return "MDE"
        case .sim: return "SIM"
        case .aom: return "AOM"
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