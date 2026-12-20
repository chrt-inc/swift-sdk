import Foundation

public enum ListingStatusEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case open
    case awarded
    case cancelled
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.open, .awarded, .cancelled]

    public init(rawValue: String) {
        switch rawValue {
        case "open": self = .open
        case "awarded": self = .awarded
        case "cancelled": self = .cancelled
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .open: return "open"
        case .awarded: return "awarded"
        case .cancelled: return "cancelled"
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