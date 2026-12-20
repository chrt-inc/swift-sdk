import Foundation

public enum BillingPeriodSortByEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case createdAtTimestamp
    case lastEditedAtTimestamp
    case periodStartAtTimestamp
    case periodEndAtTimestamp
    case amount
    case name
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.createdAtTimestamp, .lastEditedAtTimestamp, .periodStartAtTimestamp, .periodEndAtTimestamp, .amount, .name]

    public init(rawValue: String) {
        switch rawValue {
        case "created_at_timestamp": self = .createdAtTimestamp
        case "last_edited_at_timestamp": self = .lastEditedAtTimestamp
        case "period_start_at_timestamp": self = .periodStartAtTimestamp
        case "period_end_at_timestamp": self = .periodEndAtTimestamp
        case "amount": self = .amount
        case "name": self = .name
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .createdAtTimestamp: return "created_at_timestamp"
        case .lastEditedAtTimestamp: return "last_edited_at_timestamp"
        case .periodStartAtTimestamp: return "period_start_at_timestamp"
        case .periodEndAtTimestamp: return "period_end_at_timestamp"
        case .amount: return "amount"
        case .name: return "name"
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