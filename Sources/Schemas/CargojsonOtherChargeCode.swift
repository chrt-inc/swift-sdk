import Foundation

/// https://github.com/champ-cargosystems-gmbh/cargojson.champ.aero/blob/master/src/main/java/aero/champ/cargojson/common/OtherChargeCode.java
///
/// Code identifying the type of an individual charge.
/// Value is the 2-letter Cargo-IMP code.
public enum CargojsonOtherChargeCode: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case uc
    case ba
    case fa
    case bb
    case dg
    case dh
    case bc
    case aw
    case di
    case ac
    case `as`
    case at
    case br
    case bl
    case ca
    case dc
    case fc
    case lc
    case li
    case cd
    case ch
    case ja
    case be
    case cb
    case pb
    case zc
    case bf
    case ra
    case sa
    case sb
    case sf
    case ud
    case ga
    case ub
    case db
    case df
    case fb
    case cg
    case ce
    case my
    case fe
    case zb
    case tx
    case gt
    case ea
    case ka
    case pa
    case uh
    case va
    case wa
    case le
    case hr
    case bi
    case cf
    case `in`
    case ue
    case ff
    case kb
    case la
    case cc
    case bh
    case ma
    case mc
    case mo
    case mp
    case mq
    case mr
    case ms
    case mt
    case mu
    case mv
    case mw
    case mx
    case mz
    case md
    case me
    case mf
    case mg
    case mh
    case mi
    case mj
    case mk
    case ml
    case mm
    case mn
    case mb
    case hb
    case ns
    case ci
    case pk
    case pu
    case ta
    case dd
    case fd
    case dj
    case se
    case lf
    case rd
    case uf
    case rc
    case rb
    case dk
    case rf
    case cj
    case lj
    case za
    case tb
    case vb
    case sc
    case xb
    case sp
    case ss
    case tc
    case st
    case td
    case te
    case si
    case sr
    case lh
    case so
    case vc
    case sd
    case su
    case xc
    case tr
    case ug
    case tv
    case ti
    case ia
    case dv
    case lg
    case xd
    case fi
    case xe
    case bm
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.uc, .ba, .fa, .bb, .dg, .dh, .bc, .aw, .di, .ac, .`as`, .at, .br, .bl, .ca, .dc, .fc, .lc, .li, .cd, .ch, .ja, .be, .cb, .pb, .zc, .bf, .ra, .sa, .sb, .sf, .ud, .ga, .ub, .db, .df, .fb, .cg, .ce, .my, .fe, .zb, .tx, .gt, .ea, .ka, .pa, .uh, .va, .wa, .le, .hr, .bi, .cf, .`in`, .ue, .ff, .kb, .la, .cc, .bh, .ma, .mc, .mo, .mp, .mq, .mr, .ms, .mt, .mu, .mv, .mw, .mx, .mz, .md, .me, .mf, .mg, .mh, .mi, .mj, .mk, .ml, .mm, .mn, .mb, .hb, .ns, .ci, .pk, .pu, .ta, .dd, .fd, .dj, .se, .lf, .rd, .uf, .rc, .rb, .dk, .rf, .cj, .lj, .za, .tb, .vb, .sc, .xb, .sp, .ss, .tc, .st, .td, .te, .si, .sr, .lh, .so, .vc, .sd, .su, .xc, .tr, .ug, .tv, .ti, .ia, .dv, .lg, .xd, .fi, .xe, .bm]

    public init(rawValue: String) {
        switch rawValue {
        case "UC": self = .uc
        case "BA": self = .ba
        case "FA": self = .fa
        case "BB": self = .bb
        case "DG": self = .dg
        case "DH": self = .dh
        case "BC": self = .bc
        case "AW": self = .aw
        case "DI": self = .di
        case "AC": self = .ac
        case "AS": self = .`as`
        case "AT": self = .at
        case "BR": self = .br
        case "BL": self = .bl
        case "CA": self = .ca
        case "DC": self = .dc
        case "FC": self = .fc
        case "LC": self = .lc
        case "LI": self = .li
        case "CD": self = .cd
        case "CH": self = .ch
        case "JA": self = .ja
        case "BE": self = .be
        case "CB": self = .cb
        case "PB": self = .pb
        case "ZC": self = .zc
        case "BF": self = .bf
        case "RA": self = .ra
        case "SA": self = .sa
        case "SB": self = .sb
        case "SF": self = .sf
        case "UD": self = .ud
        case "GA": self = .ga
        case "UB": self = .ub
        case "DB": self = .db
        case "DF": self = .df
        case "FB": self = .fb
        case "CG": self = .cg
        case "CE": self = .ce
        case "MY": self = .my
        case "FE": self = .fe
        case "ZB": self = .zb
        case "TX": self = .tx
        case "GT": self = .gt
        case "EA": self = .ea
        case "KA": self = .ka
        case "PA": self = .pa
        case "UH": self = .uh
        case "VA": self = .va
        case "WA": self = .wa
        case "LE": self = .le
        case "HR": self = .hr
        case "BI": self = .bi
        case "CF": self = .cf
        case "IN": self = .`in`
        case "UE": self = .ue
        case "FF": self = .ff
        case "KB": self = .kb
        case "LA": self = .la
        case "CC": self = .cc
        case "BH": self = .bh
        case "MA": self = .ma
        case "MC": self = .mc
        case "MO": self = .mo
        case "MP": self = .mp
        case "MQ": self = .mq
        case "MR": self = .mr
        case "MS": self = .ms
        case "MT": self = .mt
        case "MU": self = .mu
        case "MV": self = .mv
        case "MW": self = .mw
        case "MX": self = .mx
        case "MZ": self = .mz
        case "MD": self = .md
        case "ME": self = .me
        case "MF": self = .mf
        case "MG": self = .mg
        case "MH": self = .mh
        case "MI": self = .mi
        case "MJ": self = .mj
        case "MK": self = .mk
        case "ML": self = .ml
        case "MM": self = .mm
        case "MN": self = .mn
        case "MB": self = .mb
        case "HB": self = .hb
        case "NS": self = .ns
        case "CI": self = .ci
        case "PK": self = .pk
        case "PU": self = .pu
        case "TA": self = .ta
        case "DD": self = .dd
        case "FD": self = .fd
        case "DJ": self = .dj
        case "SE": self = .se
        case "LF": self = .lf
        case "RD": self = .rd
        case "UF": self = .uf
        case "RC": self = .rc
        case "RB": self = .rb
        case "DK": self = .dk
        case "RF": self = .rf
        case "CJ": self = .cj
        case "LJ": self = .lj
        case "ZA": self = .za
        case "TB": self = .tb
        case "VB": self = .vb
        case "SC": self = .sc
        case "XB": self = .xb
        case "SP": self = .sp
        case "SS": self = .ss
        case "TC": self = .tc
        case "ST": self = .st
        case "TD": self = .td
        case "TE": self = .te
        case "SI": self = .si
        case "SR": self = .sr
        case "LH": self = .lh
        case "SO": self = .so
        case "VC": self = .vc
        case "SD": self = .sd
        case "SU": self = .su
        case "XC": self = .xc
        case "TR": self = .tr
        case "UG": self = .ug
        case "TV": self = .tv
        case "TI": self = .ti
        case "IA": self = .ia
        case "DV": self = .dv
        case "LG": self = .lg
        case "XD": self = .xd
        case "FI": self = .fi
        case "XE": self = .xe
        case "BM": self = .bm
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .uc: return "UC"
        case .ba: return "BA"
        case .fa: return "FA"
        case .bb: return "BB"
        case .dg: return "DG"
        case .dh: return "DH"
        case .bc: return "BC"
        case .aw: return "AW"
        case .di: return "DI"
        case .ac: return "AC"
        case .`as`: return "AS"
        case .at: return "AT"
        case .br: return "BR"
        case .bl: return "BL"
        case .ca: return "CA"
        case .dc: return "DC"
        case .fc: return "FC"
        case .lc: return "LC"
        case .li: return "LI"
        case .cd: return "CD"
        case .ch: return "CH"
        case .ja: return "JA"
        case .be: return "BE"
        case .cb: return "CB"
        case .pb: return "PB"
        case .zc: return "ZC"
        case .bf: return "BF"
        case .ra: return "RA"
        case .sa: return "SA"
        case .sb: return "SB"
        case .sf: return "SF"
        case .ud: return "UD"
        case .ga: return "GA"
        case .ub: return "UB"
        case .db: return "DB"
        case .df: return "DF"
        case .fb: return "FB"
        case .cg: return "CG"
        case .ce: return "CE"
        case .my: return "MY"
        case .fe: return "FE"
        case .zb: return "ZB"
        case .tx: return "TX"
        case .gt: return "GT"
        case .ea: return "EA"
        case .ka: return "KA"
        case .pa: return "PA"
        case .uh: return "UH"
        case .va: return "VA"
        case .wa: return "WA"
        case .le: return "LE"
        case .hr: return "HR"
        case .bi: return "BI"
        case .cf: return "CF"
        case .`in`: return "IN"
        case .ue: return "UE"
        case .ff: return "FF"
        case .kb: return "KB"
        case .la: return "LA"
        case .cc: return "CC"
        case .bh: return "BH"
        case .ma: return "MA"
        case .mc: return "MC"
        case .mo: return "MO"
        case .mp: return "MP"
        case .mq: return "MQ"
        case .mr: return "MR"
        case .ms: return "MS"
        case .mt: return "MT"
        case .mu: return "MU"
        case .mv: return "MV"
        case .mw: return "MW"
        case .mx: return "MX"
        case .mz: return "MZ"
        case .md: return "MD"
        case .me: return "ME"
        case .mf: return "MF"
        case .mg: return "MG"
        case .mh: return "MH"
        case .mi: return "MI"
        case .mj: return "MJ"
        case .mk: return "MK"
        case .ml: return "ML"
        case .mm: return "MM"
        case .mn: return "MN"
        case .mb: return "MB"
        case .hb: return "HB"
        case .ns: return "NS"
        case .ci: return "CI"
        case .pk: return "PK"
        case .pu: return "PU"
        case .ta: return "TA"
        case .dd: return "DD"
        case .fd: return "FD"
        case .dj: return "DJ"
        case .se: return "SE"
        case .lf: return "LF"
        case .rd: return "RD"
        case .uf: return "UF"
        case .rc: return "RC"
        case .rb: return "RB"
        case .dk: return "DK"
        case .rf: return "RF"
        case .cj: return "CJ"
        case .lj: return "LJ"
        case .za: return "ZA"
        case .tb: return "TB"
        case .vb: return "VB"
        case .sc: return "SC"
        case .xb: return "XB"
        case .sp: return "SP"
        case .ss: return "SS"
        case .tc: return "TC"
        case .st: return "ST"
        case .td: return "TD"
        case .te: return "TE"
        case .si: return "SI"
        case .sr: return "SR"
        case .lh: return "LH"
        case .so: return "SO"
        case .vc: return "VC"
        case .sd: return "SD"
        case .su: return "SU"
        case .xc: return "XC"
        case .tr: return "TR"
        case .ug: return "UG"
        case .tv: return "TV"
        case .ti: return "TI"
        case .ia: return "IA"
        case .dv: return "DV"
        case .lg: return "LG"
        case .xd: return "XD"
        case .fi: return "FI"
        case .xe: return "XE"
        case .bm: return "BM"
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