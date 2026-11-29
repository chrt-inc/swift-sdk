import Foundation

extension Requests {
    public struct AuthzServiceAccountApiKeyCreateReq: Codable, Hashable, Sendable {
        public let expiresAtTimestamp: Date?
        public let name: String
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            expiresAtTimestamp: Date? = nil,
            name: String,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.expiresAtTimestamp = expiresAtTimestamp
            self.name = name
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.expiresAtTimestamp = try container.decodeIfPresent(Date.self, forKey: .expiresAtTimestamp)
            self.name = try container.decode(String.self, forKey: .name)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.expiresAtTimestamp, forKey: .expiresAtTimestamp)
            try container.encode(self.name, forKey: .name)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case expiresAtTimestamp = "expires_at_timestamp"
            case name
        }
    }
}