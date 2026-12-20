import Foundation

public enum ListingTypeEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case dispatch
    case negotiation
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.dispatch, .negotiation]

    public init(rawValue: String) {
        switch rawValue {
        case "dispatch": self = .dispatch
        case "negotiation": self = .negotiation
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .dispatch: return "dispatch"
        case .negotiation: return "negotiation"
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