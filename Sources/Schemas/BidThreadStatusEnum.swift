import Foundation

public enum BidThreadStatusEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case open
    case accepted
    case denied
    case withdrawn
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.open, .accepted, .denied, .withdrawn]

    public init(rawValue: String) {
        switch rawValue {
        case "open": self = .open
        case "accepted": self = .accepted
        case "denied": self = .denied
        case "withdrawn": self = .withdrawn
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .open: return "open"
        case .accepted: return "accepted"
        case .denied: return "denied"
        case .withdrawn: return "withdrawn"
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