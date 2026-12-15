import Foundation

extension Requests {
    public struct ListingRemoveProviderParticipantsReq: Codable, Hashable, Sendable {
        public let participantOffChrtProviderOrgDataIds: [String]?
        public let participantProviderOrgIds: [String]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            participantOffChrtProviderOrgDataIds: [String]? = nil,
            participantProviderOrgIds: [String]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.participantOffChrtProviderOrgDataIds = participantOffChrtProviderOrgDataIds
            self.participantProviderOrgIds = participantProviderOrgIds
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.participantOffChrtProviderOrgDataIds = try container.decodeIfPresent([String].self, forKey: .participantOffChrtProviderOrgDataIds)
            self.participantProviderOrgIds = try container.decodeIfPresent([String].self, forKey: .participantProviderOrgIds)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.participantOffChrtProviderOrgDataIds, forKey: .participantOffChrtProviderOrgDataIds)
            try container.encodeIfPresent(self.participantProviderOrgIds, forKey: .participantProviderOrgIds)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case participantOffChrtProviderOrgDataIds = "participant_off_chrt_provider_org_data_ids"
            case participantProviderOrgIds = "participant_provider_org_ids"
        }
    }
}