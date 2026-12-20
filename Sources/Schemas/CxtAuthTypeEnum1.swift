import Foundation

public enum CxtAuthTypeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case xdUser
    case inetUser
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.xdUser, .inetUser]

    public init(rawValue: String) {
        switch rawValue {
        case "xd_user": self = .xdUser
        case "inet_user": self = .inetUser
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .xdUser: return "xd_user"
        case .inetUser: return "inet_user"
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