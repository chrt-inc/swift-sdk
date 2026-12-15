import Foundation

extension Requests {
    public struct BidThreadsRecordOffChrtProviderBidReq: Codable, Hashable, Sendable {
        public let comment: String?
        /// Off-chrt provider on the listing whose quote this is.
        public let offChrtProviderOrgDataId: String
        /// The provider's quoted lines.
        public let proFormaLineItems: [ProFormaLineItem1]
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            comment: String? = nil,
            offChrtProviderOrgDataId: String,
            proFormaLineItems: [ProFormaLineItem1],
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.comment = comment
            self.offChrtProviderOrgDataId = offChrtProviderOrgDataId
            self.proFormaLineItems = proFormaLineItems
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.comment = try container.decodeIfPresent(String.self, forKey: .comment)
            self.offChrtProviderOrgDataId = try container.decode(String.self, forKey: .offChrtProviderOrgDataId)
            self.proFormaLineItems = try container.decode([ProFormaLineItem1].self, forKey: .proFormaLineItems)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.comment, forKey: .comment)
            try container.encode(self.offChrtProviderOrgDataId, forKey: .offChrtProviderOrgDataId)
            try container.encode(self.proFormaLineItems, forKey: .proFormaLineItems)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case comment
            case offChrtProviderOrgDataId = "off_chrt_provider_org_data_id"
            case proFormaLineItems = "pro_forma_line_items"
        }
    }
}