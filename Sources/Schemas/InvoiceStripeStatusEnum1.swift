import Foundation

public enum InvoiceStripeStatusEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case draft
    case open
    case paid
    case uncollectible
    case void
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.draft, .open, .paid, .uncollectible, .void]

    public init(rawValue: String) {
        switch rawValue {
        case "draft": self = .draft
        case "open": self = .open
        case "paid": self = .paid
        case "uncollectible": self = .uncollectible
        case "void": self = .void
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .draft: return "draft"
        case .open: return "open"
        case .paid: return "paid"
        case .uncollectible: return "uncollectible"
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