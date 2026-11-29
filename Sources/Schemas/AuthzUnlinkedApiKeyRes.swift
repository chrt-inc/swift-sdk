import Foundation

public struct AuthzUnlinkedApiKeyRes: Codable, Hashable, Sendable {
    public let apiKeyId: String
    public let createdAtTimestamp: Date
    public let expiresAtTimestamp: Date?
    public let lastUsedAtTimestamp: Date?
    public let name: String
    public let obfuscatedValue: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        apiKeyId: String,
        createdAtTimestamp: Date,
        expiresAtTimestamp: Date? = nil,
        lastUsedAtTimestamp: Date? = nil,
        name: String,
        obfuscatedValue: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.apiKeyId = apiKeyId
        self.createdAtTimestamp = createdAtTimestamp
        self.expiresAtTimestamp = expiresAtTimestamp
        self.lastUsedAtTimestamp = lastUsedAtTimestamp
        self.name = name
        self.obfuscatedValue = obfuscatedValue
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.apiKeyId = try container.decode(String.self, forKey: .apiKeyId)
        self.createdAtTimestamp = try container.decode(Date.self, forKey: .createdAtTimestamp)
        self.expiresAtTimestamp = try container.decodeIfPresent(Date.self, forKey: .expiresAtTimestamp)
        self.lastUsedAtTimestamp = try container.decodeIfPresent(Date.self, forKey: .lastUsedAtTimestamp)
        self.name = try container.decode(String.self, forKey: .name)
        self.obfuscatedValue = try container.decode(String.self, forKey: .obfuscatedValue)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.apiKeyId, forKey: .apiKeyId)
        try container.encode(self.createdAtTimestamp, forKey: .createdAtTimestamp)
        try container.encodeIfPresent(self.expiresAtTimestamp, forKey: .expiresAtTimestamp)
        try container.encodeIfPresent(self.lastUsedAtTimestamp, forKey: .lastUsedAtTimestamp)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.obfuscatedValue, forKey: .obfuscatedValue)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case apiKeyId = "api_key_id"
        case createdAtTimestamp = "created_at_timestamp"
        case expiresAtTimestamp = "expires_at_timestamp"
        case lastUsedAtTimestamp = "last_used_at_timestamp"
        case name
        case obfuscatedValue = "obfuscated_value"
    }
}