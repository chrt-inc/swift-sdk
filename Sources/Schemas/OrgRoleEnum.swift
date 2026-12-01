import Foundation

/// Organization roles used in authenticated caller claims.
///
/// Target WorkOS roles: `admin`, `member`, `driver`.
/// NOTE: `owner` and `operator` remain temporarily for Release A so live JWTs don't 401
/// before WorkOS memberships are migrated; Release B removes them.
///
/// Access is enforced by Cedar (`app/library/cedar`); a WorkOS role only seeds a user's
/// first CHRT-managed roles. WorkOS role slugs match these enum values.
public enum OrgRoleEnum: String, Codable, Hashable, CaseIterable, Sendable {
    case owner
    case admin
    case `operator`
    case member
    case driver
}