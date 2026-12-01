import Foundation

/// The fields we read from a WorkOS organization invitation.
public struct WorkOsInvitation: Codable, Hashable, Sendable {
    public let acceptedAt: Date?
    /// Must be a string starting with `user_`
    public let acceptedUserId: String?
    public let createdAt: Date
    public let email: String
    public let expiresAt: Date
    public let id: String
    /// Must be a string starting with `user_`
    public let inviterUserId: String?
    /// Must be a string starting with `org_`
    public let organizationId: String?
    public let revokedAt: Date?
    public let roleSlug: String?
    public let state: String
    public let updatedAt: Date
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        acceptedAt: Date? = nil,
        acceptedUserId: String? = nil,
        createdAt: Date,
        email: String,
        expiresAt: Date,
        id: String,
        inviterUserId: String? = nil,
        organizationId: String? = nil,
        revokedAt: Date? = nil,
        roleSlug: String? = nil,
        state: String,
        updatedAt: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.acceptedAt = acceptedAt
        self.acceptedUserId = acceptedUserId
        self.createdAt = createdAt
        self.email = email
        self.expiresAt = expiresAt
        self.id = id
        self.inviterUserId = inviterUserId
        self.organizationId = organizationId
        self.revokedAt = revokedAt
        self.roleSlug = roleSlug
        self.state = state
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.acceptedAt = try container.decodeIfPresent(Date.self, forKey: .acceptedAt)
        self.acceptedUserId = try container.decodeIfPresent(String.self, forKey: .acceptedUserId)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.email = try container.decode(String.self, forKey: .email)
        self.expiresAt = try container.decode(Date.self, forKey: .expiresAt)
        self.id = try container.decode(String.self, forKey: .id)
        self.inviterUserId = try container.decodeIfPresent(String.self, forKey: .inviterUserId)
        self.organizationId = try container.decodeIfPresent(String.self, forKey: .organizationId)
        self.revokedAt = try container.decodeIfPresent(Date.self, forKey: .revokedAt)
        self.roleSlug = try container.decodeIfPresent(String.self, forKey: .roleSlug)
        self.state = try container.decode(String.self, forKey: .state)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.acceptedAt, forKey: .acceptedAt)
        try container.encodeIfPresent(self.acceptedUserId, forKey: .acceptedUserId)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.email, forKey: .email)
        try container.encode(self.expiresAt, forKey: .expiresAt)
        try container.encode(self.id, forKey: .id)
        try container.encodeIfPresent(self.inviterUserId, forKey: .inviterUserId)
        try container.encodeIfPresent(self.organizationId, forKey: .organizationId)
        try container.encodeIfPresent(self.revokedAt, forKey: .revokedAt)
        try container.encodeIfPresent(self.roleSlug, forKey: .roleSlug)
        try container.encode(self.state, forKey: .state)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case acceptedAt = "accepted_at"
        case acceptedUserId = "accepted_user_id"
        case createdAt = "created_at"
        case email
        case expiresAt = "expires_at"
        case id
        case inviterUserId = "inviter_user_id"
        case organizationId = "organization_id"
        case revokedAt = "revoked_at"
        case roleSlug = "role_slug"
        case state
        case updatedAt = "updated_at"
    }
}