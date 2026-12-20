import Foundation

/// https://github.com/champ-cargosystems-gmbh/cargojson.champ.aero/blob/master/src/main/java/aero/champ/cargojson/common/SpecialHandlingAndDangerousGoodsCode.java
/// Codes marked (DG) are dangerous goods codes.
public enum CargojsonSpecialHandlingCode: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case act
    case aog
    case bup
    case cao
    case cat
    case nsc
    case shr
    case com
    case ecp
    case ecc
    case crt
    case col
    case rds
    case dip
    case eap
    case eaw
    case req
    case rre
    case pes
    case pef
    case eat
    case fri
    case fro
    case pep
    case att
    case goh
    case heg
    case hea
    case hum
    case pea
    case sco
    case spf
    case spx
    case lic
    case avi
    case lho
    case mal
    case pem
    case muw
    case nwp
    case obx
    case big
    case ohg
    case pac
    case per
    case pil
    case xps
    case qrt
    case rac
    case shl
    case wet
    case swp
    case sur
    case fil
    case val
    case vic
    case vol
    case vun
    case peb
    case phy
    case vag
    case fsa
    case xph
    case aer
    case vip
    case ucb
    case xpu
    case mon
    case pev
    case art
    case bsd
    case bpl
    case csl
    case dgr
    case nos
    case ppl
    case sec
    case smu
    case zxf
    case zxo
    case eli
    case elm
    case rcm
    case rcl
    case rfw
    case ice
    case rex
    case rcx
    case rgx
    case rli
    case rlm
    case rxb
    case rxc
    case rxd
    case rxe
    case rxg
    case rxs
    case rfg
    case rfl
    case rfs
    case ris
    case mag
    case rmd
    case rng
    case rop
    case rox
    case rpb
    case rpg
    case rsb
    case rrw
    case rry
    case rsc
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.act, .aog, .bup, .cao, .cat, .nsc, .shr, .com, .ecp, .ecc, .crt, .col, .rds, .dip, .eap, .eaw, .req, .rre, .pes, .pef, .eat, .fri, .fro, .pep, .att, .goh, .heg, .hea, .hum, .pea, .sco, .spf, .spx, .lic, .avi, .lho, .mal, .pem, .muw, .nwp, .obx, .big, .ohg, .pac, .per, .pil, .xps, .qrt, .rac, .shl, .wet, .swp, .sur, .fil, .val, .vic, .vol, .vun, .peb, .phy, .vag, .fsa, .xph, .aer, .vip, .ucb, .xpu, .mon, .pev, .art, .bsd, .bpl, .csl, .dgr, .nos, .ppl, .sec, .smu, .zxf, .zxo, .eli, .elm, .rcm, .rcl, .rfw, .ice, .rex, .rcx, .rgx, .rli, .rlm, .rxb, .rxc, .rxd, .rxe, .rxg, .rxs, .rfg, .rfl, .rfs, .ris, .mag, .rmd, .rng, .rop, .rox, .rpb, .rpg, .rsb, .rrw, .rry, .rsc]

    public init(rawValue: String) {
        switch rawValue {
        case "ACT": self = .act
        case "AOG": self = .aog
        case "BUP": self = .bup
        case "CAO": self = .cao
        case "CAT": self = .cat
        case "NSC": self = .nsc
        case "SHR": self = .shr
        case "COM": self = .com
        case "ECP": self = .ecp
        case "ECC": self = .ecc
        case "CRT": self = .crt
        case "COL": self = .col
        case "RDS": self = .rds
        case "DIP": self = .dip
        case "EAP": self = .eap
        case "EAW": self = .eaw
        case "REQ": self = .req
        case "RRE": self = .rre
        case "PES": self = .pes
        case "PEF": self = .pef
        case "EAT": self = .eat
        case "FRI": self = .fri
        case "FRO": self = .fro
        case "PEP": self = .pep
        case "ATT": self = .att
        case "GOH": self = .goh
        case "HEG": self = .heg
        case "HEA": self = .hea
        case "HUM": self = .hum
        case "PEA": self = .pea
        case "SCO": self = .sco
        case "SPF": self = .spf
        case "SPX": self = .spx
        case "LIC": self = .lic
        case "AVI": self = .avi
        case "LHO": self = .lho
        case "MAL": self = .mal
        case "PEM": self = .pem
        case "MUW": self = .muw
        case "NWP": self = .nwp
        case "OBX": self = .obx
        case "BIG": self = .big
        case "OHG": self = .ohg
        case "PAC": self = .pac
        case "PER": self = .per
        case "PIL": self = .pil
        case "XPS": self = .xps
        case "QRT": self = .qrt
        case "RAC": self = .rac
        case "SHL": self = .shl
        case "WET": self = .wet
        case "SWP": self = .swp
        case "SUR": self = .sur
        case "FIL": self = .fil
        case "VAL": self = .val
        case "VIC": self = .vic
        case "VOL": self = .vol
        case "VUN": self = .vun
        case "PEB": self = .peb
        case "PHY": self = .phy
        case "VAG": self = .vag
        case "FSA": self = .fsa
        case "XPH": self = .xph
        case "AER": self = .aer
        case "VIP": self = .vip
        case "UCB": self = .ucb
        case "XPU": self = .xpu
        case "MON": self = .mon
        case "PEV": self = .pev
        case "ART": self = .art
        case "BSD": self = .bsd
        case "BPL": self = .bpl
        case "CSL": self = .csl
        case "DGR": self = .dgr
        case "NOS": self = .nos
        case "PPL": self = .ppl
        case "SEC": self = .sec
        case "SMU": self = .smu
        case "ZXF": self = .zxf
        case "ZXO": self = .zxo
        case "ELI": self = .eli
        case "ELM": self = .elm
        case "RCM": self = .rcm
        case "RCL": self = .rcl
        case "RFW": self = .rfw
        case "ICE": self = .ice
        case "REX": self = .rex
        case "RCX": self = .rcx
        case "RGX": self = .rgx
        case "RLI": self = .rli
        case "RLM": self = .rlm
        case "RXB": self = .rxb
        case "RXC": self = .rxc
        case "RXD": self = .rxd
        case "RXE": self = .rxe
        case "RXG": self = .rxg
        case "RXS": self = .rxs
        case "RFG": self = .rfg
        case "RFL": self = .rfl
        case "RFS": self = .rfs
        case "RIS": self = .ris
        case "MAG": self = .mag
        case "RMD": self = .rmd
        case "RNG": self = .rng
        case "ROP": self = .rop
        case "ROX": self = .rox
        case "RPB": self = .rpb
        case "RPG": self = .rpg
        case "RSB": self = .rsb
        case "RRW": self = .rrw
        case "RRY": self = .rry
        case "RSC": self = .rsc
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .act: return "ACT"
        case .aog: return "AOG"
        case .bup: return "BUP"
        case .cao: return "CAO"
        case .cat: return "CAT"
        case .nsc: return "NSC"
        case .shr: return "SHR"
        case .com: return "COM"
        case .ecp: return "ECP"
        case .ecc: return "ECC"
        case .crt: return "CRT"
        case .col: return "COL"
        case .rds: return "RDS"
        case .dip: return "DIP"
        case .eap: return "EAP"
        case .eaw: return "EAW"
        case .req: return "REQ"
        case .rre: return "RRE"
        case .pes: return "PES"
        case .pef: return "PEF"
        case .eat: return "EAT"
        case .fri: return "FRI"
        case .fro: return "FRO"
        case .pep: return "PEP"
        case .att: return "ATT"
        case .goh: return "GOH"
        case .heg: return "HEG"
        case .hea: return "HEA"
        case .hum: return "HUM"
        case .pea: return "PEA"
        case .sco: return "SCO"
        case .spf: return "SPF"
        case .spx: return "SPX"
        case .lic: return "LIC"
        case .avi: return "AVI"
        case .lho: return "LHO"
        case .mal: return "MAL"
        case .pem: return "PEM"
        case .muw: return "MUW"
        case .nwp: return "NWP"
        case .obx: return "OBX"
        case .big: return "BIG"
        case .ohg: return "OHG"
        case .pac: return "PAC"
        case .per: return "PER"
        case .pil: return "PIL"
        case .xps: return "XPS"
        case .qrt: return "QRT"
        case .rac: return "RAC"
        case .shl: return "SHL"
        case .wet: return "WET"
        case .swp: return "SWP"
        case .sur: return "SUR"
        case .fil: return "FIL"
        case .val: return "VAL"
        case .vic: return "VIC"
        case .vol: return "VOL"
        case .vun: return "VUN"
        case .peb: return "PEB"
        case .phy: return "PHY"
        case .vag: return "VAG"
        case .fsa: return "FSA"
        case .xph: return "XPH"
        case .aer: return "AER"
        case .vip: return "VIP"
        case .ucb: return "UCB"
        case .xpu: return "XPU"
        case .mon: return "MON"
        case .pev: return "PEV"
        case .art: return "ART"
        case .bsd: return "BSD"
        case .bpl: return "BPL"
        case .csl: return "CSL"
        case .dgr: return "DGR"
        case .nos: return "NOS"
        case .ppl: return "PPL"
        case .sec: return "SEC"
        case .smu: return "SMU"
        case .zxf: return "ZXF"
        case .zxo: return "ZXO"
        case .eli: return "ELI"
        case .elm: return "ELM"
        case .rcm: return "RCM"
        case .rcl: return "RCL"
        case .rfw: return "RFW"
        case .ice: return "ICE"
        case .rex: return "REX"
        case .rcx: return "RCX"
        case .rgx: return "RGX"
        case .rli: return "RLI"
        case .rlm: return "RLM"
        case .rxb: return "RXB"
        case .rxc: return "RXC"
        case .rxd: return "RXD"
        case .rxe: return "RXE"
        case .rxg: return "RXG"
        case .rxs: return "RXS"
        case .rfg: return "RFG"
        case .rfl: return "RFL"
        case .rfs: return "RFS"
        case .ris: return "RIS"
        case .mag: return "MAG"
        case .rmd: return "RMD"
        case .rng: return "RNG"
        case .rop: return "ROP"
        case .rox: return "ROX"
        case .rpb: return "RPB"
        case .rpg: return "RPG"
        case .rsb: return "RSB"
        case .rrw: return "RRW"
        case .rry: return "RRY"
        case .rsc: return "RSC"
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