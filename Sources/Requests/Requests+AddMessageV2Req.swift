import Foundation

extension Requests {
    public struct AddMessageV2Req: Codable, Hashable, Sendable {
        /// Message content to add
        public let message: String
        public let idempotencyKey: String
        public let additionalProperties: [String: JSONValue]

        public init(
            message: String,
            idempotencyKey: String,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.message = message
            self.idempotencyKey = idempotencyKey
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.message = try container.decode(String.self, forKey: .message)
            self.idempotencyKey = try container.decode(String.self, forKey: .idempotencyKey)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(self.idempotencyKey, forKey: .idempotencyKey)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.message, forKey: .message)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case idempotencyKey = "idempotency_key"
            case message
        }
    }
}