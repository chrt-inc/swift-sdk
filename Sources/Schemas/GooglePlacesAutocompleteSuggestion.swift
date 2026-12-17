import Foundation

public struct GooglePlacesAutocompleteSuggestion: Codable, Hashable, Sendable {
    public let googlePlaceId: String
    public let mainText: String
    public let secondaryText: String?
    public let text: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        googlePlaceId: String,
        mainText: String,
        secondaryText: String? = nil,
        text: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.googlePlaceId = googlePlaceId
        self.mainText = mainText
        self.secondaryText = secondaryText
        self.text = text
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.googlePlaceId = try container.decode(String.self, forKey: .googlePlaceId)
        self.mainText = try container.decode(String.self, forKey: .mainText)
        self.secondaryText = try container.decodeIfPresent(String.self, forKey: .secondaryText)
        self.text = try container.decode(String.self, forKey: .text)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.googlePlaceId, forKey: .googlePlaceId)
        try container.encode(self.mainText, forKey: .mainText)
        try container.encodeIfPresent(self.secondaryText, forKey: .secondaryText)
        try container.encode(self.text, forKey: .text)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case googlePlaceId = "google_place_id"
        case mainText = "main_text"
        case secondaryText = "secondary_text"
        case text
    }
}