import Foundation

public struct ListingForBidderExpandedRes: Codable, Hashable, Sendable {
    /// Cedar actions the caller may take on this listing, for showing or hiding controls. The route behind each action still checks.
    public let allowedActions: [ListingForBidderExpandedResAllowedActionsItem]
    public let listingForBidder: ListingForBidder1
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        allowedActions: [ListingForBidderExpandedResAllowedActionsItem],
        listingForBidder: ListingForBidder1,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.allowedActions = allowedActions
        self.listingForBidder = listingForBidder
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.allowedActions = try container.decode([ListingForBidderExpandedResAllowedActionsItem].self, forKey: .allowedActions)
        self.listingForBidder = try container.decode(ListingForBidder1.self, forKey: .listingForBidder)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.allowedActions, forKey: .allowedActions)
        try container.encode(self.listingForBidder, forKey: .listingForBidder)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case allowedActions = "allowed_actions"
        case listingForBidder = "listing_for_bidder"
    }
}