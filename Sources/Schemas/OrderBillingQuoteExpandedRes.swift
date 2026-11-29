import Foundation

public struct OrderBillingQuoteExpandedRes: Codable, Hashable, Sendable {
    /// Cedar actions the caller may take on this quote, for showing or hiding controls. The route behind each action still checks.
    public let allowedActions: [OrderBillingQuoteExpandedResAllowedActionsItem]
    public let orderBillingQuote: OrderBillingQuote1
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        allowedActions: [OrderBillingQuoteExpandedResAllowedActionsItem],
        orderBillingQuote: OrderBillingQuote1,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.allowedActions = allowedActions
        self.orderBillingQuote = orderBillingQuote
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.allowedActions = try container.decode([OrderBillingQuoteExpandedResAllowedActionsItem].self, forKey: .allowedActions)
        self.orderBillingQuote = try container.decode(OrderBillingQuote1.self, forKey: .orderBillingQuote)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.allowedActions, forKey: .allowedActions)
        try container.encode(self.orderBillingQuote, forKey: .orderBillingQuote)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case allowedActions = "allowed_actions"
        case orderBillingQuote = "order_billing_quote"
    }
}