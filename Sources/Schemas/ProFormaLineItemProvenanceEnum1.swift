import Foundation

public enum ProFormaLineItemProvenanceEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case rateSheet
    case adHoc
    case proForma
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.rateSheet, .adHoc, .proForma]

    public init(rawValue: String) {
        switch rawValue {
        case "rate_sheet": self = .rateSheet
        case "ad_hoc": self = .adHoc
        case "pro_forma": self = .proForma
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .rateSheet: return "rate_sheet"
        case .adHoc: return "ad_hoc"
        case .proForma: return "pro_forma"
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