import Foundation

public struct OrdersForProvidersExecutionTimes: Codable, Hashable, Sendable {
    public let order: OrdersForProvidersOrderTimes?
    public let plannedWindow: OrdersForProvidersPlannedWindowTimes?
    public let recordedEvent: OrdersForProvidersTaskEventTimes?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        order: OrdersForProvidersOrderTimes? = nil,
        plannedWindow: OrdersForProvidersPlannedWindowTimes? = nil,
        recordedEvent: OrdersForProvidersTaskEventTimes? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.order = order
        self.plannedWindow = plannedWindow
        self.recordedEvent = recordedEvent
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.order = try container.decodeIfPresent(OrdersForProvidersOrderTimes.self, forKey: .order)
        self.plannedWindow = try container.decodeIfPresent(OrdersForProvidersPlannedWindowTimes.self, forKey: .plannedWindow)
        self.recordedEvent = try container.decodeIfPresent(OrdersForProvidersTaskEventTimes.self, forKey: .recordedEvent)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.order, forKey: .order)
        try container.encodeIfPresent(self.plannedWindow, forKey: .plannedWindow)
        try container.encodeIfPresent(self.recordedEvent, forKey: .recordedEvent)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case order
        case plannedWindow = "planned_window"
        case recordedEvent = "recorded_event"
    }
}