import Foundation

public struct OrdersTableSuggestStop: Codable, Hashable, Sendable {
    /// Goes into `task_filter.geo_circle`; starts at a 1-mile radius.
    public let geoCircle: OrdersForProvidersGeoCircle
    public let locationAddress: String?
    public let locationName: String?
    /// Visible stops with this name and address, up to 1000 matches.
    public let stopCount: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        geoCircle: OrdersForProvidersGeoCircle,
        locationAddress: String? = nil,
        locationName: String? = nil,
        stopCount: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.geoCircle = geoCircle
        self.locationAddress = locationAddress
        self.locationName = locationName
        self.stopCount = stopCount
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.geoCircle = try container.decode(OrdersForProvidersGeoCircle.self, forKey: .geoCircle)
        self.locationAddress = try container.decodeIfPresent(String.self, forKey: .locationAddress)
        self.locationName = try container.decodeIfPresent(String.self, forKey: .locationName)
        self.stopCount = try container.decode(Int.self, forKey: .stopCount)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.geoCircle, forKey: .geoCircle)
        try container.encodeIfPresent(self.locationAddress, forKey: .locationAddress)
        try container.encodeIfPresent(self.locationName, forKey: .locationName)
        try container.encode(self.stopCount, forKey: .stopCount)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case geoCircle = "geo_circle"
        case locationAddress = "location_address"
        case locationName = "location_name"
        case stopCount = "stop_count"
    }
}