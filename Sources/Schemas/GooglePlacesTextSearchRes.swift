import Foundation

public struct GooglePlacesTextSearchRes: Codable, Hashable, Sendable {
    public let places: [GooglePlacesTextSearchResult]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        places: [GooglePlacesTextSearchResult],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.places = places
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.places = try container.decode([GooglePlacesTextSearchResult].self, forKey: .places)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.places, forKey: .places)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case places
    }
}