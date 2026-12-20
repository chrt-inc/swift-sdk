import Foundation

public struct RateSheetLocationRate1: Codable, Hashable, Sendable {
    public let flatRate: Double
    public let pricingZoneId: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        flatRate: Double,
        pricingZoneId: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.flatRate = flatRate
        self.pricingZoneId = pricingZoneId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.flatRate = try container.decode(Double.self, forKey: .flatRate)
        self.pricingZoneId = try container.decode(String.self, forKey: .pricingZoneId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.flatRate, forKey: .flatRate)
        try container.encode(self.pricingZoneId, forKey: .pricingZoneId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case flatRate = "flat_rate"
        case pricingZoneId = "pricing_zone_id"
    }
}