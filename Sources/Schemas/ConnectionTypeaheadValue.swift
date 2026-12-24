import Foundation

/// A suggested name with its connections and the identities a list filter takes.
///
/// Each identity is on CHRT (`org_ids`) or off CHRT (`off_chrt_org_data_ids`).
public struct ConnectionTypeaheadValue: Codable, Hashable, Sendable {
    public let connectionIds: [String]
    public let offChrtOrgDataIds: [String]
    public let orgIds: [String]
    public let value: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        connectionIds: [String],
        offChrtOrgDataIds: [String],
        orgIds: [String],
        value: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.connectionIds = connectionIds
        self.offChrtOrgDataIds = offChrtOrgDataIds
        self.orgIds = orgIds
        self.value = value
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.connectionIds = try container.decode([String].self, forKey: .connectionIds)
        self.offChrtOrgDataIds = try container.decode([String].self, forKey: .offChrtOrgDataIds)
        self.orgIds = try container.decode([String].self, forKey: .orgIds)
        self.value = try container.decode(String.self, forKey: .value)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.connectionIds, forKey: .connectionIds)
        try container.encode(self.offChrtOrgDataIds, forKey: .offChrtOrgDataIds)
        try container.encode(self.orgIds, forKey: .orgIds)
        try container.encode(self.value, forKey: .value)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case connectionIds = "connection_ids"
        case offChrtOrgDataIds = "off_chrt_org_data_ids"
        case orgIds = "org_ids"
        case value
    }
}