import Foundation

/// All supplied predicates must match the same visible task.
public struct OrdersForProvidersTaskFilter: Codable, Hashable, Sendable {
    /// Match any listed task action.
    public let actions: [ActionsItem]?
    public let plannedWindow: OrdersForProvidersPlannedWindowFilter?
    public let radius: OrdersForProvidersTaskRadius?
    public let recordedEvent: OrdersForProvidersTaskEventFilter?
    /// Choose the first pickup or last delivery in planned order among visible tasks before testing any predicates.
    public let selector: OrdersForProvidersTaskSelector?
    /// Match any listed current task status.
    public let statuses: [TaskStatusEnum1]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        actions: [ActionsItem]? = nil,
        plannedWindow: OrdersForProvidersPlannedWindowFilter? = nil,
        radius: OrdersForProvidersTaskRadius? = nil,
        recordedEvent: OrdersForProvidersTaskEventFilter? = nil,
        selector: OrdersForProvidersTaskSelector? = nil,
        statuses: [TaskStatusEnum1]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.actions = actions
        self.plannedWindow = plannedWindow
        self.radius = radius
        self.recordedEvent = recordedEvent
        self.selector = selector
        self.statuses = statuses
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.actions = try container.decodeIfPresent([ActionsItem].self, forKey: .actions)
        self.plannedWindow = try container.decodeIfPresent(OrdersForProvidersPlannedWindowFilter.self, forKey: .plannedWindow)
        self.radius = try container.decodeIfPresent(OrdersForProvidersTaskRadius.self, forKey: .radius)
        self.recordedEvent = try container.decodeIfPresent(OrdersForProvidersTaskEventFilter.self, forKey: .recordedEvent)
        self.selector = try container.decodeIfPresent(OrdersForProvidersTaskSelector.self, forKey: .selector)
        self.statuses = try container.decodeIfPresent([TaskStatusEnum1].self, forKey: .statuses)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.actions, forKey: .actions)
        try container.encodeIfPresent(self.plannedWindow, forKey: .plannedWindow)
        try container.encodeIfPresent(self.radius, forKey: .radius)
        try container.encodeIfPresent(self.recordedEvent, forKey: .recordedEvent)
        try container.encodeIfPresent(self.selector, forKey: .selector)
        try container.encodeIfPresent(self.statuses, forKey: .statuses)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case actions
        case plannedWindow = "planned_window"
        case radius
        case recordedEvent = "recorded_event"
        case selector
        case statuses
    }
}