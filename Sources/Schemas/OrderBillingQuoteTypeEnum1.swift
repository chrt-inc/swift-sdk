import Foundation

public enum OrderBillingQuoteTypeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case nonBinding
    case fixed
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.nonBinding, .fixed]

    public init(rawValue: String) {
        switch rawValue {
        case "non_binding": self = .nonBinding
        case "fixed": self = .fixed
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .nonBinding: return "non_binding"
        case .fixed: return "fixed"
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