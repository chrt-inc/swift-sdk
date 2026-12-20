import Foundation

public enum BillingCurrencyCodeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case usd
    case cad
    case eur
    case gbp
    case mxn
    case aud
    case jpy
    case cny
    case chf
    case inr
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.usd, .cad, .eur, .gbp, .mxn, .aud, .jpy, .cny, .chf, .inr]

    public init(rawValue: String) {
        switch rawValue {
        case "USD": self = .usd
        case "CAD": self = .cad
        case "EUR": self = .eur
        case "GBP": self = .gbp
        case "MXN": self = .mxn
        case "AUD": self = .aud
        case "JPY": self = .jpy
        case "CNY": self = .cny
        case "CHF": self = .chf
        case "INR": self = .inr
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .usd: return "USD"
        case .cad: return "CAD"
        case .eur: return "EUR"
        case .gbp: return "GBP"
        case .mxn: return "MXN"
        case .aud: return "AUD"
        case .jpy: return "JPY"
        case .cny: return "CNY"
        case .chf: return "CHF"
        case .inr: return "INR"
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