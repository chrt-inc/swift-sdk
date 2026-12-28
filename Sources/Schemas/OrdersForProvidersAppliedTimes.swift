import Foundation

public struct OrdersForProvidersAppliedTimes: Codable, Hashable, Sendable {
    public let flightDeparture: OrdersForProvidersAppliedFlightDeparture?
    public let orderTimeRange: OrdersForProvidersAppliedOrderTimeRange?
    public let plannedWindow: OrdersForProvidersAppliedPlannedWindow?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        flightDeparture: OrdersForProvidersAppliedFlightDeparture? = nil,
        orderTimeRange: OrdersForProvidersAppliedOrderTimeRange? = nil,
        plannedWindow: OrdersForProvidersAppliedPlannedWindow? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.flightDeparture = flightDeparture
        self.orderTimeRange = orderTimeRange
        self.plannedWindow = plannedWindow
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.flightDeparture = try container.decodeIfPresent(OrdersForProvidersAppliedFlightDeparture.self, forKey: .flightDeparture)
        self.orderTimeRange = try container.decodeIfPresent(OrdersForProvidersAppliedOrderTimeRange.self, forKey: .orderTimeRange)
        self.plannedWindow = try container.decodeIfPresent(OrdersForProvidersAppliedPlannedWindow.self, forKey: .plannedWindow)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.flightDeparture, forKey: .flightDeparture)
        try container.encodeIfPresent(self.orderTimeRange, forKey: .orderTimeRange)
        try container.encodeIfPresent(self.plannedWindow, forKey: .plannedWindow)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case flightDeparture = "flight_departure"
        case orderTimeRange = "order_time_range"
        case plannedWindow = "planned_window"
    }
}