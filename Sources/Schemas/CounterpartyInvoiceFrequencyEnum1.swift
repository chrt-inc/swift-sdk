import Foundation

public enum CounterpartyInvoiceFrequencyEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case perOrder
    case weekly
    case biweekly
    case semiMonthly
    case monthly
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.perOrder, .weekly, .biweekly, .semiMonthly, .monthly]

    public init(rawValue: String) {
        switch rawValue {
        case "per_order": self = .perOrder
        case "weekly": self = .weekly
        case "biweekly": self = .biweekly
        case "semi_monthly": self = .semiMonthly
        case "monthly": self = .monthly
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .perOrder: return "per_order"
        case .weekly: return "weekly"
        case .biweekly: return "biweekly"
        case .semiMonthly: return "semi_monthly"
        case .monthly: return "monthly"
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