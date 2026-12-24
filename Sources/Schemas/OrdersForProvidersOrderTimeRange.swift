import Foundation

/// Supply a start, an end, or both. For a calendar day, start at local
/// midnight and end at the following local midnight.
public struct OrdersForProvidersOrderTimeRange: Codable, Hashable, Sendable {
    /// Exclusive end.
    public let endOffsetSeconds: Int?
    public let field: OrdersForProvidersOrderTimestampField
    /// Inclusive start.
    public let startOffsetSeconds: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        endOffsetSeconds: Int? = nil,
        field: OrdersForProvidersOrderTimestampField,
        startOffsetSeconds: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.endOffsetSeconds = endOffsetSeconds
        self.field = field
        self.startOffsetSeconds = startOffsetSeconds
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.endOffsetSeconds = try container.decodeIfPresent(Int.self, forKey: .endOffsetSeconds)
        self.field = try container.decode(OrdersForProvidersOrderTimestampField.self, forKey: .field)
        self.startOffsetSeconds = try container.decodeIfPresent(Int.self, forKey: .startOffsetSeconds)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.endOffsetSeconds, forKey: .endOffsetSeconds)
        try container.encode(self.field, forKey: .field)
        try container.encodeIfPresent(self.startOffsetSeconds, forKey: .startOffsetSeconds)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case endOffsetSeconds = "end_offset_seconds"
        case field
        case startOffsetSeconds = "start_offset_seconds"
    }
}