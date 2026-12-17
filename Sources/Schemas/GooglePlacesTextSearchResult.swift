import Foundation

public struct GooglePlacesTextSearchResult: Codable, Hashable, Sendable {
    public let address: String
    public let googlePlaceId: String
    public let location: LocationFeature
    public let name: String?
    public let placeTypes: [String]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        address: String,
        googlePlaceId: String,
        location: LocationFeature,
        name: String? = nil,
        placeTypes: [String],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.address = address
        self.googlePlaceId = googlePlaceId
        self.location = location
        self.name = name
        self.placeTypes = placeTypes
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.address = try container.decode(String.self, forKey: .address)
        self.googlePlaceId = try container.decode(String.self, forKey: .googlePlaceId)
        self.location = try container.decode(LocationFeature.self, forKey: .location)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.placeTypes = try container.decode([String].self, forKey: .placeTypes)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.address, forKey: .address)
        try container.encode(self.googlePlaceId, forKey: .googlePlaceId)
        try container.encode(self.location, forKey: .location)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encode(self.placeTypes, forKey: .placeTypes)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case address
        case googlePlaceId = "google_place_id"
        case location
        case name
        case placeTypes = "place_types"
    }
}