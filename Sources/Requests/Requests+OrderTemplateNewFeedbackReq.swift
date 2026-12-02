import Foundation

extension Requests {
    public struct OrderTemplateNewFeedbackReq: Codable, Hashable, Sendable {
        public let anchorTimestamp: Date?
        public let orderTemplateNewCore: OrderTemplateNewCore1
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            anchorTimestamp: Date? = nil,
            orderTemplateNewCore: OrderTemplateNewCore1,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.anchorTimestamp = anchorTimestamp
            self.orderTemplateNewCore = orderTemplateNewCore
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.anchorTimestamp = try container.decodeIfPresent(Date.self, forKey: .anchorTimestamp)
            self.orderTemplateNewCore = try container.decode(OrderTemplateNewCore1.self, forKey: .orderTemplateNewCore)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.anchorTimestamp, forKey: .anchorTimestamp)
            try container.encode(self.orderTemplateNewCore, forKey: .orderTemplateNewCore)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case anchorTimestamp = "anchor_timestamp"
            case orderTemplateNewCore = "order_template_new_core"
        }
    }
}