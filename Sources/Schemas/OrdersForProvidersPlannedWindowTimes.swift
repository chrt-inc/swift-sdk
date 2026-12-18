import Foundation

public struct OrdersForProvidersPlannedWindowTimes: Codable, Hashable, Sendable {
    /// Exclusive end of the search range.
    public let end: OrdersForProvidersFixedTime
    public let mode: OrdersForProvidersPlannedWindowMode
    /// Inclusive start of the search range.
    public let start: OrdersForProvidersFixedTime
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        end: OrdersForProvidersFixedTime,
        mode: OrdersForProvidersPlannedWindowMode,
        start: OrdersForProvidersFixedTime,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.end = end
        self.mode = mode
        self.start = start
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.end = try container.decode(OrdersForProvidersFixedTime.self, forKey: .end)
        self.mode = try container.decode(OrdersForProvidersPlannedWindowMode.self, forKey: .mode)
        self.start = try container.decode(OrdersForProvidersFixedTime.self, forKey: .start)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.end, forKey: .end)
        try container.encode(self.mode, forKey: .mode)
        try container.encode(self.start, forKey: .start)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case end
        case mode
        case start
    }
}