import Foundation

public enum AuthzActionEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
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
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.readUser, .listUsers, .readGroup, .listGroups, .readCustomRole, .listCustomRoles, .createGroup, .updateGroup, .deleteGroup, .updateUserAccess, .updateUserSuperUser, .createCustomRole, .updateCustomRole, .deleteCustomRole, .listUnlinkedApiKeys, .listInvitations, .createServiceAccount, .createServiceAccountApiKey, .linkServiceAccountApiKey, .revokeServiceAccountApiKey, .inviteAdmin, .inviteMember, .inviteDriver, .resendInvitation, .revokeInvitation, .updateMemberRole, .removeMember]

    public init(rawValue: String) {
        switch rawValue {
        case "readUser": self = .readUser
        case "listUsers": self = .listUsers
        case "readGroup": self = .readGroup
        case "listGroups": self = .listGroups
        case "readCustomRole": self = .readCustomRole
        case "listCustomRoles": self = .listCustomRoles
        case "createGroup": self = .createGroup
        case "updateGroup": self = .updateGroup
        case "deleteGroup": self = .deleteGroup
        case "updateUserAccess": self = .updateUserAccess
        case "updateUserSuperUser": self = .updateUserSuperUser
        case "createCustomRole": self = .createCustomRole
        case "updateCustomRole": self = .updateCustomRole
        case "deleteCustomRole": self = .deleteCustomRole
        case "listUnlinkedApiKeys": self = .listUnlinkedApiKeys
        case "listInvitations": self = .listInvitations
        case "createServiceAccount": self = .createServiceAccount
        case "createServiceAccountApiKey": self = .createServiceAccountApiKey
        case "linkServiceAccountApiKey": self = .linkServiceAccountApiKey
        case "revokeServiceAccountApiKey": self = .revokeServiceAccountApiKey
        case "inviteAdmin": self = .inviteAdmin
        case "inviteMember": self = .inviteMember
        case "inviteDriver": self = .inviteDriver
        case "resendInvitation": self = .resendInvitation
        case "revokeInvitation": self = .revokeInvitation
        case "updateMemberRole": self = .updateMemberRole
        case "removeMember": self = .removeMember
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .readUser: return "readUser"
        case .listUsers: return "listUsers"
        case .readGroup: return "readGroup"
        case .listGroups: return "listGroups"
        case .readCustomRole: return "readCustomRole"
        case .listCustomRoles: return "listCustomRoles"
        case .createGroup: return "createGroup"
        case .updateGroup: return "updateGroup"
        case .deleteGroup: return "deleteGroup"
        case .updateUserAccess: return "updateUserAccess"
        case .updateUserSuperUser: return "updateUserSuperUser"
        case .createCustomRole: return "createCustomRole"
        case .updateCustomRole: return "updateCustomRole"
        case .deleteCustomRole: return "deleteCustomRole"
        case .listUnlinkedApiKeys: return "listUnlinkedApiKeys"
        case .listInvitations: return "listInvitations"
        case .createServiceAccount: return "createServiceAccount"
        case .createServiceAccountApiKey: return "createServiceAccountApiKey"
        case .linkServiceAccountApiKey: return "linkServiceAccountApiKey"
        case .revokeServiceAccountApiKey: return "revokeServiceAccountApiKey"
        case .inviteAdmin: return "inviteAdmin"
        case .inviteMember: return "inviteMember"
        case .inviteDriver: return "inviteDriver"
        case .resendInvitation: return "resendInvitation"
        case .revokeInvitation: return "revokeInvitation"
        case .updateMemberRole: return "updateMemberRole"
        case .removeMember: return "removeMember"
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