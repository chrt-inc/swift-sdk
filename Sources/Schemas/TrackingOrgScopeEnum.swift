import Foundation

public enum TrackingOrgScopeEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case owned
    case shared
    case ownedAndShared
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.owned, .shared, .ownedAndShared]

    public init(rawValue: String) {
        switch rawValue {
        case "owned": self = .owned
        case "shared": self = .shared
        case "owned_and_shared": self = .ownedAndShared
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .owned: return "owned"
        case .shared: return "shared"
        case .ownedAndShared: return "owned_and_shared"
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