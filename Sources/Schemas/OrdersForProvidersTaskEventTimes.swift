import Foundation

public struct OrdersForProvidersTaskEventTimes: Codable, Hashable, Sendable {
    /// Exclusive end of the search range.
    public let end: OrdersForProvidersFixedTime
    public let event: OrdersForProvidersTaskEvent
    /// Inclusive start of the search range.
    public let start: OrdersForProvidersFixedTime
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        end: OrdersForProvidersFixedTime,
        event: OrdersForProvidersTaskEvent,
        start: OrdersForProvidersFixedTime,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.end = end
        self.event = event
        self.start = start
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.end = try container.decode(OrdersForProvidersFixedTime.self, forKey: .end)
        self.event = try container.decode(OrdersForProvidersTaskEvent.self, forKey: .event)
        self.start = try container.decode(OrdersForProvidersFixedTime.self, forKey: .start)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.end, forKey: .end)
        try container.encode(self.event, forKey: .event)
        try container.encode(self.start, forKey: .start)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case end
        case event
        case start
    }
}