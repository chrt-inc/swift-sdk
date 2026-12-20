import Foundation

/// https://github.com/champ-cargosystems-gmbh/cargojson.champ.aero/blob/master/src/main/java/aero/champ/cargojson/common/ParticipantType.java
public enum CargojsonParticipantType: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case air
    case apt
    case agt
    case brk
    case cag
    case cne
    case ctm
    case dcl
    case dec
    case ffw
    case gha
    case ptt
    case shp
    case trk
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.air, .apt, .agt, .brk, .cag, .cne, .ctm, .dcl, .dec, .ffw, .gha, .ptt, .shp, .trk]

    public init(rawValue: String) {
        switch rawValue {
        case "AIR": self = .air
        case "APT": self = .apt
        case "AGT": self = .agt
        case "BRK": self = .brk
        case "CAG": self = .cag
        case "CNE": self = .cne
        case "CTM": self = .ctm
        case "DCL": self = .dcl
        case "DEC": self = .dec
        case "FFW": self = .ffw
        case "GHA": self = .gha
        case "PTT": self = .ptt
        case "SHP": self = .shp
        case "TRK": self = .trk
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .air: return "AIR"
        case .apt: return "APT"
        case .agt: return "AGT"
        case .brk: return "BRK"
        case .cag: return "CAG"
        case .cne: return "CNE"
        case .ctm: return "CTM"
        case .dcl: return "DCL"
        case .dec: return "DEC"
        case .ffw: return "FFW"
        case .gha: return "GHA"
        case .ptt: return "PTT"
        case .shp: return "SHP"
        case .trk: return "TRK"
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