import Foundation

public struct OrgBiddingGroupListItemRes: Codable, Hashable, Sendable {
    public let id: String
    public let createdAtTimestamp: Date
    /// Must be a string starting with `user_`
    public let createdByUserId: String
    public let groupName: String
    public let lastEditedAtTimestamp: Date
    public let offChrtProviderOrgDataIds: [String]?
    public let offChrtProviders: [OffChrtOrgData1]?
    /// Must be a string starting with `org_`
    public let ownerOrgId: String
    public let providerOrgIds: [String]?
    public let providers: [OrgPublicData1]?
    public let schemaVersion: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        createdAtTimestamp: Date,
        createdByUserId: String,
        groupName: String,
        lastEditedAtTimestamp: Date,
        offChrtProviderOrgDataIds: [String]? = nil,
        offChrtProviders: [OffChrtOrgData1]? = nil,
        ownerOrgId: String,
        providerOrgIds: [String]? = nil,
        providers: [OrgPublicData1]? = nil,
        schemaVersion: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.createdAtTimestamp = createdAtTimestamp
        self.createdByUserId = createdByUserId
        self.groupName = groupName
        self.lastEditedAtTimestamp = lastEditedAtTimestamp
        self.offChrtProviderOrgDataIds = offChrtProviderOrgDataIds
        self.offChrtProviders = offChrtProviders
        self.ownerOrgId = ownerOrgId
        self.providerOrgIds = providerOrgIds
        self.providers = providers
        self.schemaVersion = schemaVersion
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.createdAtTimestamp = try container.decode(Date.self, forKey: .createdAtTimestamp)
        self.createdByUserId = try container.decode(String.self, forKey: .createdByUserId)
        self.groupName = try container.decode(String.self, forKey: .groupName)
        self.lastEditedAtTimestamp = try container.decode(Date.self, forKey: .lastEditedAtTimestamp)
        self.offChrtProviderOrgDataIds = try container.decodeIfPresent([String].self, forKey: .offChrtProviderOrgDataIds)
        self.offChrtProviders = try container.decodeIfPresent([OffChrtOrgData1].self, forKey: .offChrtProviders)
        self.ownerOrgId = try container.decode(String.self, forKey: .ownerOrgId)
        self.providerOrgIds = try container.decodeIfPresent([String].self, forKey: .providerOrgIds)
        self.providers = try container.decodeIfPresent([OrgPublicData1].self, forKey: .providers)
        self.schemaVersion = try container.decode(Int.self, forKey: .schemaVersion)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.createdAtTimestamp, forKey: .createdAtTimestamp)
        try container.encode(self.createdByUserId, forKey: .createdByUserId)
        try container.encode(self.groupName, forKey: .groupName)
        try container.encode(self.lastEditedAtTimestamp, forKey: .lastEditedAtTimestamp)
        try container.encodeIfPresent(self.offChrtProviderOrgDataIds, forKey: .offChrtProviderOrgDataIds)
        try container.encodeIfPresent(self.offChrtProviders, forKey: .offChrtProviders)
        try container.encode(self.ownerOrgId, forKey: .ownerOrgId)
        try container.encodeIfPresent(self.providerOrgIds, forKey: .providerOrgIds)
        try container.encodeIfPresent(self.providers, forKey: .providers)
        try container.encode(self.schemaVersion, forKey: .schemaVersion)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id = "_id"
        case createdAtTimestamp = "created_at_timestamp"
        case createdByUserId = "created_by_user_id"
        case groupName = "group_name"
        case lastEditedAtTimestamp = "last_edited_at_timestamp"
        case offChrtProviderOrgDataIds = "off_chrt_provider_org_data_ids"
        case offChrtProviders = "off_chrt_providers"
        case ownerOrgId = "owner_org_id"
        case providerOrgIds = "provider_org_ids"
        case providers
        case schemaVersion = "schema_version"
    }
}