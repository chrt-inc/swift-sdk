import Foundation

public enum BidActionEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case submit
    case counter
    case accept
    case deny
    case withdraw
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.submit, .counter, .accept, .deny, .withdraw]

    public init(rawValue: String) {
        switch rawValue {
        case "submit": self = .submit
        case "counter": self = .counter
        case "accept": self = .accept
        case "deny": self = .deny
        case "withdraw": self = .withdraw
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .submit: return "submit"
        case .counter: return "counter"
        case .accept: return "accept"
        case .deny: return "deny"
        case .withdraw: return "withdraw"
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