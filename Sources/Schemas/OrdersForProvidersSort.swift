import Foundation

/// One sort key for a lifecycle timestamp.
public struct OrdersForProvidersSort: Codable, Hashable, Sendable {
    public let direction: SortOrderEnum?
    public let field: OrdersForProvidersOrderTimestampField?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        direction: SortOrderEnum? = nil,
        field: OrdersForProvidersOrderTimestampField? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.direction = direction
        self.field = field
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.direction = try container.decodeIfPresent(SortOrderEnum.self, forKey: .direction)
        self.field = try container.decodeIfPresent(OrdersForProvidersOrderTimestampField.self, forKey: .field)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.direction, forKey: .direction)
        try container.encodeIfPresent(self.field, forKey: .field)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case direction
        case field
    }
}