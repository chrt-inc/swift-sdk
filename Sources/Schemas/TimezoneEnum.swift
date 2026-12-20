import Foundation

public enum TimezoneEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case americaLosAngeles
    case americaDenver
    case americaChicago
    case americaNewYork
    case americaAnchorage
    case pacificHonolulu
    case europeLondon
    case europeParis
    case europeBerlin
    case europeAmsterdam
    case europeRome
    case europeMadrid
    case europeZurich
    case europeStockholm
    case europeWarsaw
    case europeAthens
    case utc
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.americaLosAngeles, .americaDenver, .americaChicago, .americaNewYork, .americaAnchorage, .pacificHonolulu, .europeLondon, .europeParis, .europeBerlin, .europeAmsterdam, .europeRome, .europeMadrid, .europeZurich, .europeStockholm, .europeWarsaw, .europeAthens, .utc]

    public init(rawValue: String) {
        switch rawValue {
        case "America/Los_Angeles": self = .americaLosAngeles
        case "America/Denver": self = .americaDenver
        case "America/Chicago": self = .americaChicago
        case "America/New_York": self = .americaNewYork
        case "America/Anchorage": self = .americaAnchorage
        case "Pacific/Honolulu": self = .pacificHonolulu
        case "Europe/London": self = .europeLondon
        case "Europe/Paris": self = .europeParis
        case "Europe/Berlin": self = .europeBerlin
        case "Europe/Amsterdam": self = .europeAmsterdam
        case "Europe/Rome": self = .europeRome
        case "Europe/Madrid": self = .europeMadrid
        case "Europe/Zurich": self = .europeZurich
        case "Europe/Stockholm": self = .europeStockholm
        case "Europe/Warsaw": self = .europeWarsaw
        case "Europe/Athens": self = .europeAthens
        case "UTC": self = .utc
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .americaLosAngeles: return "America/Los_Angeles"
        case .americaDenver: return "America/Denver"
        case .americaChicago: return "America/Chicago"
        case .americaNewYork: return "America/New_York"
        case .americaAnchorage: return "America/Anchorage"
        case .pacificHonolulu: return "Pacific/Honolulu"
        case .europeLondon: return "Europe/London"
        case .europeParis: return "Europe/Paris"
        case .europeBerlin: return "Europe/Berlin"
        case .europeAmsterdam: return "Europe/Amsterdam"
        case .europeRome: return "Europe/Rome"
        case .europeMadrid: return "Europe/Madrid"
        case .europeZurich: return "Europe/Zurich"
        case .europeStockholm: return "Europe/Stockholm"
        case .europeWarsaw: return "Europe/Warsaw"
        case .europeAthens: return "Europe/Athens"
        case .utc: return "UTC"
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