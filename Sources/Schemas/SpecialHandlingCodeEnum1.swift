import Foundation

public enum SpecialHandlingCodeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case act
    case agc
    case alo
    case aog
    case att
    case avi
    case axa
    case big
    case bsa
    case bup
    case cao
    case cat
    case cc
    case cof
    case col
    case com
    case cou
    case crt
    case csl
    case cur
    case ddx
    case dgd
    case dgr
    case dic
    case dip
    case dir
    case dns
    case eap
    case eat
    case eaw
    case ebi
    case ebm
    case ecc
    case ecp
    case eli
    case elm
    case emd
    case ert
    case exc
    case fil
    case fra
    case frc
    case fri
    case fro
    case ftr
    case gcr
    case gld
    case gob
    case goh
    case hea
    case heg
    case hnt
    case hst
    case hum
    case iat
    case ibs
    case ice
    case imp
    case lho
    case lic
    case mag
    case mal
    case mdc
    case mex
    case muw
    case nsc
    case nst
    case nwp
    case obx
    case ohg
    case pac
    case pax
    case pea
    case peb
    case ped
    case pef
    case pel
    case pem
    case pep
    case per
    case pes
    case phy
    case pil
    case pip
    case ppr
    case pri
    case pro
    case pxd
    case pxs
    case qrt
    case qwt
    case rac
    case rbi
    case rbm
    case rcl
    case rcm
    case rcs
    case rcx
    case rds
    case req
    case rex
    case rfg
    case rfl
    case rfs
    case rfw
    case rgx
    case ris
    case rli
    case rlm
    case rmd
    case rng
    case rop
    case rox
    case rpb
    case rpg
    case rre
    case rrw
    case rry
    case rsb
    case rsc
    case rxb
    case rxc
    case rxd
    case rxe
    case rxg
    case rxs
    case sbu
    case sco
    case sec
    case sen
    case shl
    case shr
    case smc
    case sml
    case smu
    case spf
    case spx
    case sss
    case sur
    case svc
    case swp
    case trc
    case tru
    case tts
    case ttt
    case ucb
    case uks
    case uld
    case unkn
    case val
    case veh
    case vic
    case vol
    case vun
    case wet
    case xps
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.act, .agc, .alo, .aog, .att, .avi, .axa, .big, .bsa, .bup, .cao, .cat, .cc, .cof, .col, .com, .cou, .crt, .csl, .cur, .ddx, .dgd, .dgr, .dic, .dip, .dir, .dns, .eap, .eat, .eaw, .ebi, .ebm, .ecc, .ecp, .eli, .elm, .emd, .ert, .exc, .fil, .fra, .frc, .fri, .fro, .ftr, .gcr, .gld, .gob, .goh, .hea, .heg, .hnt, .hst, .hum, .iat, .ibs, .ice, .imp, .lho, .lic, .mag, .mal, .mdc, .mex, .muw, .nsc, .nst, .nwp, .obx, .ohg, .pac, .pax, .pea, .peb, .ped, .pef, .pel, .pem, .pep, .per, .pes, .phy, .pil, .pip, .ppr, .pri, .pro, .pxd, .pxs, .qrt, .qwt, .rac, .rbi, .rbm, .rcl, .rcm, .rcs, .rcx, .rds, .req, .rex, .rfg, .rfl, .rfs, .rfw, .rgx, .ris, .rli, .rlm, .rmd, .rng, .rop, .rox, .rpb, .rpg, .rre, .rrw, .rry, .rsb, .rsc, .rxb, .rxc, .rxd, .rxe, .rxg, .rxs, .sbu, .sco, .sec, .sen, .shl, .shr, .smc, .sml, .smu, .spf, .spx, .sss, .sur, .svc, .swp, .trc, .tru, .tts, .ttt, .ucb, .uks, .uld, .unkn, .val, .veh, .vic, .vol, .vun, .wet, .xps]

    public init(rawValue: String) {
        switch rawValue {
        case "ACT": self = .act
        case "AGC": self = .agc
        case "ALO": self = .alo
        case "AOG": self = .aog
        case "ATT": self = .att
        case "AVI": self = .avi
        case "AXA": self = .axa
        case "BIG": self = .big
        case "BSA": self = .bsa
        case "BUP": self = .bup
        case "CAO": self = .cao
        case "CAT": self = .cat
        case "CC": self = .cc
        case "COF": self = .cof
        case "COL": self = .col
        case "COM": self = .com
        case "COU": self = .cou
        case "CRT": self = .crt
        case "CSL": self = .csl
        case "CUR": self = .cur
        case "DDX": self = .ddx
        case "DGD": self = .dgd
        case "DGR": self = .dgr
        case "DIC": self = .dic
        case "DIP": self = .dip
        case "DIR": self = .dir
        case "DNS": self = .dns
        case "EAP": self = .eap
        case "EAT": self = .eat
        case "EAW": self = .eaw
        case "EBI": self = .ebi
        case "EBM": self = .ebm
        case "ECC": self = .ecc
        case "ECP": self = .ecp
        case "ELI": self = .eli
        case "ELM": self = .elm
        case "EMD": self = .emd
        case "ERT": self = .ert
        case "EXC": self = .exc
        case "FIL": self = .fil
        case "FRA": self = .fra
        case "FRC": self = .frc
        case "FRI": self = .fri
        case "FRO": self = .fro
        case "FTR": self = .ftr
        case "GCR": self = .gcr
        case "GLD": self = .gld
        case "GOB": self = .gob
        case "GOH": self = .goh
        case "HEA": self = .hea
        case "HEG": self = .heg
        case "HNT": self = .hnt
        case "HST": self = .hst
        case "HUM": self = .hum
        case "IAT": self = .iat
        case "IBS": self = .ibs
        case "ICE": self = .ice
        case "IMP": self = .imp
        case "LHO": self = .lho
        case "LIC": self = .lic
        case "MAG": self = .mag
        case "MAL": self = .mal
        case "MDC": self = .mdc
        case "MEX": self = .mex
        case "MUW": self = .muw
        case "NSC": self = .nsc
        case "NST": self = .nst
        case "NWP": self = .nwp
        case "OBX": self = .obx
        case "OHG": self = .ohg
        case "PAC": self = .pac
        case "PAX": self = .pax
        case "PEA": self = .pea
        case "PEB": self = .peb
        case "PED": self = .ped
        case "PEF": self = .pef
        case "PEL": self = .pel
        case "PEM": self = .pem
        case "PEP": self = .pep
        case "PER": self = .per
        case "PES": self = .pes
        case "PHY": self = .phy
        case "PIL": self = .pil
        case "PIP": self = .pip
        case "PPR": self = .ppr
        case "PRI": self = .pri
        case "PRO": self = .pro
        case "PXD": self = .pxd
        case "PXS": self = .pxs
        case "QRT": self = .qrt
        case "QWT": self = .qwt
        case "RAC": self = .rac
        case "RBI": self = .rbi
        case "RBM": self = .rbm
        case "RCL": self = .rcl
        case "RCM": self = .rcm
        case "RCS": self = .rcs
        case "RCX": self = .rcx
        case "RDS": self = .rds
        case "REQ": self = .req
        case "REX": self = .rex
        case "RFG": self = .rfg
        case "RFL": self = .rfl
        case "RFS": self = .rfs
        case "RFW": self = .rfw
        case "RGX": self = .rgx
        case "RIS": self = .ris
        case "RLI": self = .rli
        case "RLM": self = .rlm
        case "RMD": self = .rmd
        case "RNG": self = .rng
        case "ROP": self = .rop
        case "ROX": self = .rox
        case "RPB": self = .rpb
        case "RPG": self = .rpg
        case "RRE": self = .rre
        case "RRW": self = .rrw
        case "RRY": self = .rry
        case "RSB": self = .rsb
        case "RSC": self = .rsc
        case "RXB": self = .rxb
        case "RXC": self = .rxc
        case "RXD": self = .rxd
        case "RXE": self = .rxe
        case "RXG": self = .rxg
        case "RXS": self = .rxs
        case "SBU": self = .sbu
        case "SCO": self = .sco
        case "SEC": self = .sec
        case "SEN": self = .sen
        case "SHL": self = .shl
        case "SHR": self = .shr
        case "SMC": self = .smc
        case "SML": self = .sml
        case "SMU": self = .smu
        case "SPF": self = .spf
        case "SPX": self = .spx
        case "SSS": self = .sss
        case "SUR": self = .sur
        case "SVC": self = .svc
        case "SWP": self = .swp
        case "TRC": self = .trc
        case "TRU": self = .tru
        case "TTS": self = .tts
        case "TTT": self = .ttt
        case "UCB": self = .ucb
        case "UKS": self = .uks
        case "ULD": self = .uld
        case "UNKN": self = .unkn
        case "VAL": self = .val
        case "VEH": self = .veh
        case "VIC": self = .vic
        case "VOL": self = .vol
        case "VUN": self = .vun
        case "WET": self = .wet
        case "XPS": self = .xps
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .act: return "ACT"
        case .agc: return "AGC"
        case .alo: return "ALO"
        case .aog: return "AOG"
        case .att: return "ATT"
        case .avi: return "AVI"
        case .axa: return "AXA"
        case .big: return "BIG"
        case .bsa: return "BSA"
        case .bup: return "BUP"
        case .cao: return "CAO"
        case .cat: return "CAT"
        case .cc: return "CC"
        case .cof: return "COF"
        case .col: return "COL"
        case .com: return "COM"
        case .cou: return "COU"
        case .crt: return "CRT"
        case .csl: return "CSL"
        case .cur: return "CUR"
        case .ddx: return "DDX"
        case .dgd: return "DGD"
        case .dgr: return "DGR"
        case .dic: return "DIC"
        case .dip: return "DIP"
        case .dir: return "DIR"
        case .dns: return "DNS"
        case .eap: return "EAP"
        case .eat: return "EAT"
        case .eaw: return "EAW"
        case .ebi: return "EBI"
        case .ebm: return "EBM"
        case .ecc: return "ECC"
        case .ecp: return "ECP"
        case .eli: return "ELI"
        case .elm: return "ELM"
        case .emd: return "EMD"
        case .ert: return "ERT"
        case .exc: return "EXC"
        case .fil: return "FIL"
        case .fra: return "FRA"
        case .frc: return "FRC"
        case .fri: return "FRI"
        case .fro: return "FRO"
        case .ftr: return "FTR"
        case .gcr: return "GCR"
        case .gld: return "GLD"
        case .gob: return "GOB"
        case .goh: return "GOH"
        case .hea: return "HEA"
        case .heg: return "HEG"
        case .hnt: return "HNT"
        case .hst: return "HST"
        case .hum: return "HUM"
        case .iat: return "IAT"
        case .ibs: return "IBS"
        case .ice: return "ICE"
        case .imp: return "IMP"
        case .lho: return "LHO"
        case .lic: return "LIC"
        case .mag: return "MAG"
        case .mal: return "MAL"
        case .mdc: return "MDC"
        case .mex: return "MEX"
        case .muw: return "MUW"
        case .nsc: return "NSC"
        case .nst: return "NST"
        case .nwp: return "NWP"
        case .obx: return "OBX"
        case .ohg: return "OHG"
        case .pac: return "PAC"
        case .pax: return "PAX"
        case .pea: return "PEA"
        case .peb: return "PEB"
        case .ped: return "PED"
        case .pef: return "PEF"
        case .pel: return "PEL"
        case .pem: return "PEM"
        case .pep: return "PEP"
        case .per: return "PER"
        case .pes: return "PES"
        case .phy: return "PHY"
        case .pil: return "PIL"
        case .pip: return "PIP"
        case .ppr: return "PPR"
        case .pri: return "PRI"
        case .pro: return "PRO"
        case .pxd: return "PXD"
        case .pxs: return "PXS"
        case .qrt: return "QRT"
        case .qwt: return "QWT"
        case .rac: return "RAC"
        case .rbi: return "RBI"
        case .rbm: return "RBM"
        case .rcl: return "RCL"
        case .rcm: return "RCM"
        case .rcs: return "RCS"
        case .rcx: return "RCX"
        case .rds: return "RDS"
        case .req: return "REQ"
        case .rex: return "REX"
        case .rfg: return "RFG"
        case .rfl: return "RFL"
        case .rfs: return "RFS"
        case .rfw: return "RFW"
        case .rgx: return "RGX"
        case .ris: return "RIS"
        case .rli: return "RLI"
        case .rlm: return "RLM"
        case .rmd: return "RMD"
        case .rng: return "RNG"
        case .rop: return "ROP"
        case .rox: return "ROX"
        case .rpb: return "RPB"
        case .rpg: return "RPG"
        case .rre: return "RRE"
        case .rrw: return "RRW"
        case .rry: return "RRY"
        case .rsb: return "RSB"
        case .rsc: return "RSC"
        case .rxb: return "RXB"
        case .rxc: return "RXC"
        case .rxd: return "RXD"
        case .rxe: return "RXE"
        case .rxg: return "RXG"
        case .rxs: return "RXS"
        case .sbu: return "SBU"
        case .sco: return "SCO"
        case .sec: return "SEC"
        case .sen: return "SEN"
        case .shl: return "SHL"
        case .shr: return "SHR"
        case .smc: return "SMC"
        case .sml: return "SML"
        case .smu: return "SMU"
        case .spf: return "SPF"
        case .spx: return "SPX"
        case .sss: return "SSS"
        case .sur: return "SUR"
        case .svc: return "SVC"
        case .swp: return "SWP"
        case .trc: return "TRC"
        case .tru: return "TRU"
        case .tts: return "TTS"
        case .ttt: return "TTT"
        case .ucb: return "UCB"
        case .uks: return "UKS"
        case .uld: return "ULD"
        case .unkn: return "UNKN"
        case .val: return "VAL"
        case .veh: return "VEH"
        case .vic: return "VIC"
        case .vol: return "VOL"
        case .vun: return "VUN"
        case .wet: return "WET"
        case .xps: return "XPS"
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