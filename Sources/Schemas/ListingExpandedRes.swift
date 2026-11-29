import Foundation

public struct ListingExpandedRes: Codable, Hashable, Sendable {
    /// Cedar actions the caller may take on this listing, for showing or hiding controls. The route behind each action still checks.
    public let allowedActions: [ListingExpandedResAllowedActionsItem]
    public let listing: Listing1
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        allowedActions: [ListingExpandedResAllowedActionsItem],
        listing: Listing1,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.allowedActions = allowedActions
        self.listing = listing
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.allowedActions = try container.decode([ListingExpandedResAllowedActionsItem].self, forKey: .allowedActions)
        self.listing = try container.decode(Listing1.self, forKey: .listing)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.allowedActions, forKey: .allowedActions)
        try container.encode(self.listing, forKey: .listing)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case allowedActions = "allowed_actions"
        case listing
    }
}