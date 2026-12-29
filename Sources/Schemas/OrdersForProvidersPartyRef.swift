import Foundation

/// One party: an org on CHRT (`org_id`) or an off-CHRT org (`off_chrt_org_data_id`), never both.
///
/// Filters take a list of these, so one filter can mix both kinds:
/// `[{"org_id": "org_A"}, {"off_chrt_org_data_id": "665f..."}]`.
public struct OrdersForProvidersPartyRef: Codable, Hashable, Sendable {
    public let offChrtOrgDataId: String?
    /// Must be a string starting with `org_`
    public let orgId: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        offChrtOrgDataId: String? = nil,
        orgId: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.offChrtOrgDataId = offChrtOrgDataId
        self.orgId = orgId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.offChrtOrgDataId = try container.decodeIfPresent(String.self, forKey: .offChrtOrgDataId)
        self.orgId = try container.decodeIfPresent(String.self, forKey: .orgId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.offChrtOrgDataId, forKey: .offChrtOrgDataId)
        try container.encodeIfPresent(self.orgId, forKey: .orgId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case offChrtOrgDataId = "off_chrt_org_data_id"
        case orgId = "org_id"
    }
}