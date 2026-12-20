import Foundation

public enum Role: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case admin
    case member
    case driver
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.admin, .member, .driver]

    public init(rawValue: String) {
        switch rawValue {
        case "admin": self = .admin
        case "member": self = .member
        case "driver": self = .driver
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .admin: return "admin"
        case .member: return "member"
        case .driver: return "driver"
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