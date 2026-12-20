import Foundation

/// IATA Cargo-IMP method of payment codes, e.g. PP all charges prepaid, CC all charges collect.
public enum CargoOnFlightAirWaybillChargeCodeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case ca
    case cb
    case cc
    case ce
    case cg
    case ch
    case cm
    case cp
    case cx
    case cz
    case nc
    case ng
    case np
    case nt
    case nx
    case nz
    case pc
    case pd
    case pe
    case pf
    case pg
    case ph
    case pp
    case px
    case pz
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.ca, .cb, .cc, .ce, .cg, .ch, .cm, .cp, .cx, .cz, .nc, .ng, .np, .nt, .nx, .nz, .pc, .pd, .pe, .pf, .pg, .ph, .pp, .px, .pz]

    public init(rawValue: String) {
        switch rawValue {
        case "CA": self = .ca
        case "CB": self = .cb
        case "CC": self = .cc
        case "CE": self = .ce
        case "CG": self = .cg
        case "CH": self = .ch
        case "CM": self = .cm
        case "CP": self = .cp
        case "CX": self = .cx
        case "CZ": self = .cz
        case "NC": self = .nc
        case "NG": self = .ng
        case "NP": self = .np
        case "NT": self = .nt
        case "NX": self = .nx
        case "NZ": self = .nz
        case "PC": self = .pc
        case "PD": self = .pd
        case "PE": self = .pe
        case "PF": self = .pf
        case "PG": self = .pg
        case "PH": self = .ph
        case "PP": self = .pp
        case "PX": self = .px
        case "PZ": self = .pz
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .ca: return "CA"
        case .cb: return "CB"
        case .cc: return "CC"
        case .ce: return "CE"
        case .cg: return "CG"
        case .ch: return "CH"
        case .cm: return "CM"
        case .cp: return "CP"
        case .cx: return "CX"
        case .cz: return "CZ"
        case .nc: return "NC"
        case .ng: return "NG"
        case .np: return "NP"
        case .nt: return "NT"
        case .nx: return "NX"
        case .nz: return "NZ"
        case .pc: return "PC"
        case .pd: return "PD"
        case .pe: return "PE"
        case .pf: return "PF"
        case .pg: return "PG"
        case .ph: return "PH"
        case .pp: return "PP"
        case .px: return "PX"
        case .pz: return "PZ"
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