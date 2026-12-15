import Foundation

public struct SavedView1: Codable, Hashable, Sendable {
    public let id: String
    public let agGridColumnState: [SavedViewAgGridColumnState1]?
    public let createdAtTimestamp: Date
    /// Must be a string starting with `user_`
    public let createdByUserId: String
    public let description: String?
    public let lastEditedAtTimestamp: Date
    /// Must be a string starting with `user_`
    public let lastEditedByUserId: String
    public let name: String
    /// Must be a string starting with `org_`
    public let orgId: String
    public let queryParams: [SavedViewQueryParam1]?
    public let schemaVersion: Int
    public let table: SavedViewTableEnum1
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        agGridColumnState: [SavedViewAgGridColumnState1]? = nil,
        createdAtTimestamp: Date,
        createdByUserId: String,
        description: String? = nil,
        lastEditedAtTimestamp: Date,
        lastEditedByUserId: String,
        name: String,
        orgId: String,
        queryParams: [SavedViewQueryParam1]? = nil,
        schemaVersion: Int,
        table: SavedViewTableEnum1,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.agGridColumnState = agGridColumnState
        self.createdAtTimestamp = createdAtTimestamp
        self.createdByUserId = createdByUserId
        self.description = description
        self.lastEditedAtTimestamp = lastEditedAtTimestamp
        self.lastEditedByUserId = lastEditedByUserId
        self.name = name
        self.orgId = orgId
        self.queryParams = queryParams
        self.schemaVersion = schemaVersion
        self.table = table
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.agGridColumnState = try container.decodeIfPresent([SavedViewAgGridColumnState1].self, forKey: .agGridColumnState)
        self.createdAtTimestamp = try container.decode(Date.self, forKey: .createdAtTimestamp)
        self.createdByUserId = try container.decode(String.self, forKey: .createdByUserId)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.lastEditedAtTimestamp = try container.decode(Date.self, forKey: .lastEditedAtTimestamp)
        self.lastEditedByUserId = try container.decode(String.self, forKey: .lastEditedByUserId)
        self.name = try container.decode(String.self, forKey: .name)
        self.orgId = try container.decode(String.self, forKey: .orgId)
        self.queryParams = try container.decodeIfPresent([SavedViewQueryParam1].self, forKey: .queryParams)
        self.schemaVersion = try container.decode(Int.self, forKey: .schemaVersion)
        self.table = try container.decode(SavedViewTableEnum1.self, forKey: .table)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encodeIfPresent(self.agGridColumnState, forKey: .agGridColumnState)
        try container.encode(self.createdAtTimestamp, forKey: .createdAtTimestamp)
        try container.encode(self.createdByUserId, forKey: .createdByUserId)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encode(self.lastEditedAtTimestamp, forKey: .lastEditedAtTimestamp)
        try container.encode(self.lastEditedByUserId, forKey: .lastEditedByUserId)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.orgId, forKey: .orgId)
        try container.encodeIfPresent(self.queryParams, forKey: .queryParams)
        try container.encode(self.schemaVersion, forKey: .schemaVersion)
        try container.encode(self.table, forKey: .table)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id = "_id"
        case agGridColumnState = "ag_grid_column_state"
        case createdAtTimestamp = "created_at_timestamp"
        case createdByUserId = "created_by_user_id"
        case description
        case lastEditedAtTimestamp = "last_edited_at_timestamp"
        case lastEditedByUserId = "last_edited_by_user_id"
        case name
        case orgId = "org_id"
        case queryParams = "query_params"
        case schemaVersion = "schema_version"
        case table
    }
}