import Foundation

public struct OrdersForProvidersAppliedOrderTimeRange: Codable, Hashable, Sendable {
    /// Exclusive end.
    public let end: Date?
    public let field: OrdersForProvidersOrderTimestampField
    /// Inclusive start.
    public let start: Date?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        end: Date? = nil,
        field: OrdersForProvidersOrderTimestampField,
        start: Date? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.end = end
        self.field = field
        self.start = start
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.end = try container.decodeIfPresent(Date.self, forKey: .end)
        self.field = try container.decode(OrdersForProvidersOrderTimestampField.self, forKey: .field)
        self.start = try container.decodeIfPresent(Date.self, forKey: .start)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.end, forKey: .end)
        try container.encode(self.field, forKey: .field)
        try container.encodeIfPresent(self.start, forKey: .start)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case end
        case field
        case start
    }
}