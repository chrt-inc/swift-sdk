import Foundation

public enum AuthzActionEnum: String, Codable, Hashable, CaseIterable, Sendable {
    case readUser
    case listUsers
    case readGroup
    case listGroups
    case readCustomRole
    case listCustomRoles
    case createGroup
    case updateGroup
    case deleteGroup
    case updateUserAccess
    case updateUserSuperUser
    case createCustomRole
    case updateCustomRole
    case deleteCustomRole
    case listUnlinkedApiKeys
    case listInvitations
    case createServiceAccount
    case createServiceAccountApiKey
    case linkServiceAccountApiKey
    case revokeServiceAccountApiKey
    case inviteAdmin
    case inviteMember
    case inviteDriver
    case resendInvitation
    case revokeInvitation
    case updateMemberRole
    case removeMember
}