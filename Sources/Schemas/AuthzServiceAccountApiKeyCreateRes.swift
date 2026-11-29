import Foundation

public struct AuthzServiceAccountApiKeyCreateRes: Codable, Hashable, Sendable {
    public let apiKeyId: String
    public let expiresAtTimestamp: Date?
    public let name: String
    public let obfuscatedValue: String
    /// The API key secret. Shown only in this response.
    public let value: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        apiKeyId: String,
        expiresAtTimestamp: Date? = nil,
        name: String,
        obfuscatedValue: String,
        value: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.apiKeyId = apiKeyId
        self.expiresAtTimestamp = expiresAtTimestamp
        self.name = name
        self.obfuscatedValue = obfuscatedValue
        self.value = value
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.apiKeyId = try container.decode(String.self, forKey: .apiKeyId)
        self.expiresAtTimestamp = try container.decodeIfPresent(Date.self, forKey: .expiresAtTimestamp)
        self.name = try container.decode(String.self, forKey: .name)
        self.obfuscatedValue = try container.decode(String.self, forKey: .obfuscatedValue)
        self.value = try container.decode(String.self, forKey: .value)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.apiKeyId, forKey: .apiKeyId)
        try container.encodeIfPresent(self.expiresAtTimestamp, forKey: .expiresAtTimestamp)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.obfuscatedValue, forKey: .obfuscatedValue)
        try container.encode(self.value, forKey: .value)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case apiKeyId = "api_key_id"
        case expiresAtTimestamp = "expires_at_timestamp"
        case name
        case obfuscatedValue = "obfuscated_value"
        case value
    }
}