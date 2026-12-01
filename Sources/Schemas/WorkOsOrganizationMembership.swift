import Foundation

/// The fields we read from a WorkOS organization membership.
public struct WorkOsOrganizationMembership: Codable, Hashable, Sendable {
    public let createdAt: Date
    public let id: String
    /// Must be a string starting with `org_`
    public let organizationId: String
    public let role: WorkOsMembershipRole
    public let status: String
    public let updatedAt: Date
    /// Must be a string starting with `user_`
    public let userId: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        createdAt: Date,
        id: String,
        organizationId: String,
        role: WorkOsMembershipRole,
        status: String,
        updatedAt: Date,
        userId: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.createdAt = createdAt
        self.id = id
        self.organizationId = organizationId
        self.role = role
        self.status = status
        self.updatedAt = updatedAt
        self.userId = userId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.id = try container.decode(String.self, forKey: .id)
        self.organizationId = try container.decode(String.self, forKey: .organizationId)
        self.role = try container.decode(WorkOsMembershipRole.self, forKey: .role)
        self.status = try container.decode(String.self, forKey: .status)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.userId = try container.decode(String.self, forKey: .userId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.organizationId, forKey: .organizationId)
        try container.encode(self.role, forKey: .role)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encode(self.userId, forKey: .userId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case createdAt = "created_at"
        case id
        case organizationId = "organization_id"
        case role
        case status
        case updatedAt = "updated_at"
        case userId = "user_id"
    }
}