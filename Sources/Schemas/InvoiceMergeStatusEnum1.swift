import Foundation

public enum InvoiceMergeStatusEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case draft
    case submitted
    case open
    case partiallyPaid
    case paid
    case void
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.draft, .submitted, .open, .partiallyPaid, .paid, .void]

    public init(rawValue: String) {
        switch rawValue {
        case "draft": self = .draft
        case "submitted": self = .submitted
        case "open": self = .open
        case "partially_paid": self = .partiallyPaid
        case "paid": self = .paid
        case "void": self = .void
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .draft: return "draft"
        case .submitted: return "submitted"
        case .open: return "open"
        case .partiallyPaid: return "partially_paid"
        case .paid: return "paid"
        case .void: return "void"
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