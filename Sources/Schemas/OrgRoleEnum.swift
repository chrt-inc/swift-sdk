import Foundation

/// Organization roles used in authenticated caller claims.
///
/// Target WorkOS roles: `admin`, `member`, `driver`.
/// NOTE: `owner` and `operator` remain temporarily for Release A so live JWTs don't 401
/// before WorkOS memberships are migrated; Release B removes them.
///
/// Access is enforced by Cedar (`app/library/cedar`); a WorkOS role only seeds a user's
/// first CHRT-managed roles. WorkOS role slugs match these enum values.
public enum OrgRoleEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case owner
    case admin
    case `operator`
    case member
    case driver
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.owner, .admin, .`operator`, .member, .driver]

    public init(rawValue: String) {
        switch rawValue {
        case "owner": self = .owner
        case "admin": self = .admin
        case "operator": self = .`operator`
        case "member": self = .member
        case "driver": self = .driver
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .owner: return "owner"
        case .admin: return "admin"
        case .`operator`: return "operator"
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