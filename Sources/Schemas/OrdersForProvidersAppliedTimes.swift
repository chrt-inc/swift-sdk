import Foundation

public struct OrdersForProvidersAppliedTimes: Codable, Hashable, Sendable {
    public let orderTimeRange: OrdersForProvidersAppliedOrderTimeRange?
    public let plannedWindow: OrdersForProvidersAppliedPlannedWindow?
    public let recordedEvent: OrdersForProvidersAppliedTaskEvent?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        orderTimeRange: OrdersForProvidersAppliedOrderTimeRange? = nil,
        plannedWindow: OrdersForProvidersAppliedPlannedWindow? = nil,
        recordedEvent: OrdersForProvidersAppliedTaskEvent? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.orderTimeRange = orderTimeRange
        self.plannedWindow = plannedWindow
        self.recordedEvent = recordedEvent
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.orderTimeRange = try container.decodeIfPresent(OrdersForProvidersAppliedOrderTimeRange.self, forKey: .orderTimeRange)
        self.plannedWindow = try container.decodeIfPresent(OrdersForProvidersAppliedPlannedWindow.self, forKey: .plannedWindow)
        self.recordedEvent = try container.decodeIfPresent(OrdersForProvidersAppliedTaskEvent.self, forKey: .recordedEvent)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.orderTimeRange, forKey: .orderTimeRange)
        try container.encodeIfPresent(self.plannedWindow, forKey: .plannedWindow)
        try container.encodeIfPresent(self.recordedEvent, forKey: .recordedEvent)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case orderTimeRange = "order_time_range"
        case plannedWindow = "planned_window"
        case recordedEvent = "recorded_event"
    }
}