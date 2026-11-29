import Foundation

public struct OrderTemplateNewExpandedRes: Codable, Hashable, Sendable {
    /// Cedar actions the caller may take on this order template, for showing or hiding controls. The route behind each action still checks.
    public let allowedActions: [OrderTemplateNewExpandedResAllowedActionsItem]
    public let orderTemplateNew: OrderTemplateNew1
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        allowedActions: [OrderTemplateNewExpandedResAllowedActionsItem],
        orderTemplateNew: OrderTemplateNew1,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.allowedActions = allowedActions
        self.orderTemplateNew = orderTemplateNew
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.allowedActions = try container.decode([OrderTemplateNewExpandedResAllowedActionsItem].self, forKey: .allowedActions)
        self.orderTemplateNew = try container.decode(OrderTemplateNew1.self, forKey: .orderTemplateNew)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.allowedActions, forKey: .allowedActions)
        try container.encode(self.orderTemplateNew, forKey: .orderTemplateNew)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case allowedActions = "allowed_actions"
        case orderTemplateNew = "order_template_new"
    }
}