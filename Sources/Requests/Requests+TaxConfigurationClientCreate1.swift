import Foundation

extension Requests {
    public struct TaxConfigurationClientCreate1: Codable, Hashable, Sendable {
        public let counterpartyDriverId: String?
        public let counterpartyOffChrtOrgDataId: String?
        /// Must be a string starting with `org_`
        public let counterpartyOrgId: String?
        public let name: String
        public let pricingZoneId: String?
        public let schemaVersion: Int
        public let taxRules: [TaxRule1]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            counterpartyDriverId: String? = nil,
            counterpartyOffChrtOrgDataId: String? = nil,
            counterpartyOrgId: String? = nil,
            name: String,
            pricingZoneId: String? = nil,
            schemaVersion: Int,
            taxRules: [TaxRule1]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.counterpartyDriverId = counterpartyDriverId
            self.counterpartyOffChrtOrgDataId = counterpartyOffChrtOrgDataId
            self.counterpartyOrgId = counterpartyOrgId
            self.name = name
            self.pricingZoneId = pricingZoneId
            self.schemaVersion = schemaVersion
            self.taxRules = taxRules
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.counterpartyDriverId = try container.decodeIfPresent(String.self, forKey: .counterpartyDriverId)
            self.counterpartyOffChrtOrgDataId = try container.decodeIfPresent(String.self, forKey: .counterpartyOffChrtOrgDataId)
            self.counterpartyOrgId = try container.decodeIfPresent(String.self, forKey: .counterpartyOrgId)
            self.name = try container.decode(String.self, forKey: .name)
            self.pricingZoneId = try container.decodeIfPresent(String.self, forKey: .pricingZoneId)
            self.schemaVersion = try container.decode(Int.self, forKey: .schemaVersion)
            self.taxRules = try container.decodeIfPresent([TaxRule1].self, forKey: .taxRules)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.counterpartyDriverId, forKey: .counterpartyDriverId)
            try container.encodeIfPresent(self.counterpartyOffChrtOrgDataId, forKey: .counterpartyOffChrtOrgDataId)
            try container.encodeIfPresent(self.counterpartyOrgId, forKey: .counterpartyOrgId)
            try container.encode(self.name, forKey: .name)
            try container.encodeIfPresent(self.pricingZoneId, forKey: .pricingZoneId)
            try container.encode(self.schemaVersion, forKey: .schemaVersion)
            try container.encodeIfPresent(self.taxRules, forKey: .taxRules)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case counterpartyDriverId = "counterparty_driver_id"
            case counterpartyOffChrtOrgDataId = "counterparty_off_chrt_org_data_id"
            case counterpartyOrgId = "counterparty_org_id"
            case name
            case pricingZoneId = "pricing_zone_id"
            case schemaVersion = "schema_version"
            case taxRules = "tax_rules"
        }
    }
}