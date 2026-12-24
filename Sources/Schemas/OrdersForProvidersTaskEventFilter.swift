import Foundation

public struct OrdersForProvidersTaskEventFilter: Codable, Hashable, Sendable {
    /// Exclusive end.
    public let endOffsetSeconds: Int
    /// Match the lifecycle timestamp currently stored on the task, independent of status. Missing or cleared timestamps do not match. Does not search submissions or event history.
    public let event: OrdersForProvidersTaskEvent
    /// Inclusive start.
    public let startOffsetSeconds: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        endOffsetSeconds: Int,
        event: OrdersForProvidersTaskEvent,
        startOffsetSeconds: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.endOffsetSeconds = endOffsetSeconds
        self.event = event
        self.startOffsetSeconds = startOffsetSeconds
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.endOffsetSeconds = try container.decode(Int.self, forKey: .endOffsetSeconds)
        self.event = try container.decode(OrdersForProvidersTaskEvent.self, forKey: .event)
        self.startOffsetSeconds = try container.decode(Int.self, forKey: .startOffsetSeconds)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.endOffsetSeconds, forKey: .endOffsetSeconds)
        try container.encode(self.event, forKey: .event)
        try container.encode(self.startOffsetSeconds, forKey: .startOffsetSeconds)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case endOffsetSeconds = "end_offset_seconds"
        case event
        case startOffsetSeconds = "start_offset_seconds"
    }
}