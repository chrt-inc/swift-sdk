import Foundation

/// All supplied predicates must match the same visible task.
public struct OrdersForProvidersTaskFilter: Codable, Hashable, Sendable {
    /// Match any listed task action.
    public let actions: [ActionsItem]?
    public let geoCircle: OrdersForProvidersGeoCircle?
    public let plannedWindow: OrdersForProvidersPlannedWindowFilter?
    public let recordedEvent: OrdersForProvidersTaskEventFilter?
    /// Match any listed current task status.
    public let statuses: [TaskStatusEnum1]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        actions: [ActionsItem]? = nil,
        geoCircle: OrdersForProvidersGeoCircle? = nil,
        plannedWindow: OrdersForProvidersPlannedWindowFilter? = nil,
        recordedEvent: OrdersForProvidersTaskEventFilter? = nil,
        statuses: [TaskStatusEnum1]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.actions = actions
        self.geoCircle = geoCircle
        self.plannedWindow = plannedWindow
        self.recordedEvent = recordedEvent
        self.statuses = statuses
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.actions = try container.decodeIfPresent([ActionsItem].self, forKey: .actions)
        self.geoCircle = try container.decodeIfPresent(OrdersForProvidersGeoCircle.self, forKey: .geoCircle)
        self.plannedWindow = try container.decodeIfPresent(OrdersForProvidersPlannedWindowFilter.self, forKey: .plannedWindow)
        self.recordedEvent = try container.decodeIfPresent(OrdersForProvidersTaskEventFilter.self, forKey: .recordedEvent)
        self.statuses = try container.decodeIfPresent([TaskStatusEnum1].self, forKey: .statuses)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.actions, forKey: .actions)
        try container.encodeIfPresent(self.geoCircle, forKey: .geoCircle)
        try container.encodeIfPresent(self.plannedWindow, forKey: .plannedWindow)
        try container.encodeIfPresent(self.recordedEvent, forKey: .recordedEvent)
        try container.encodeIfPresent(self.statuses, forKey: .statuses)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case actions
        case geoCircle = "geo_circle"
        case plannedWindow = "planned_window"
        case recordedEvent = "recorded_event"
        case statuses
    }
}