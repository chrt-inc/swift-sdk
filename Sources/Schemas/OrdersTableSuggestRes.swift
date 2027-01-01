import Foundation

public struct OrdersTableSuggestRes: Codable, Hashable, Sendable {
    /// Each goes into `filters.coordinator_labels`; labels where every typed word starts a word of the label, in any order (`rush morn` and `morning rush` match `QA rush morning`), most used first.
    public let coordinatorLabels: [LabelFacetCount]
    /// Each goes into `filters.executor_labels`; labels where every typed word starts a word of the label, in any order, most used first.
    public let executorLabels: [LabelFacetCount]
    /// Goes into `filters.flight`. Set when the text reads as a flight number, such as `UA 456`.
    public let flight: OrdersForProvidersFlightFilter?
    /// Each goes into `filters.order_ids`; best reference match first. A reference is the order's short ID, off-CHRT reference ID, or AWB number, or a task or task group short ID on it, so an order can match on an ID it doesn't list here.
    public let orders: [OrdersTableSuggestOrder]
    /// Goes into `filters.reference_text`. Set when the text is 3+ characters and matched an order.
    public let referenceText: String?
    /// Visible stops whose name or address matches, best match first.
    public let stops: [OrdersTableSuggestStop]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        coordinatorLabels: [LabelFacetCount],
        executorLabels: [LabelFacetCount],
        flight: OrdersForProvidersFlightFilter? = nil,
        orders: [OrdersTableSuggestOrder],
        referenceText: String? = nil,
        stops: [OrdersTableSuggestStop],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.coordinatorLabels = coordinatorLabels
        self.executorLabels = executorLabels
        self.flight = flight
        self.orders = orders
        self.referenceText = referenceText
        self.stops = stops
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.coordinatorLabels = try container.decode([LabelFacetCount].self, forKey: .coordinatorLabels)
        self.executorLabels = try container.decode([LabelFacetCount].self, forKey: .executorLabels)
        self.flight = try container.decodeIfPresent(OrdersForProvidersFlightFilter.self, forKey: .flight)
        self.orders = try container.decode([OrdersTableSuggestOrder].self, forKey: .orders)
        self.referenceText = try container.decodeIfPresent(String.self, forKey: .referenceText)
        self.stops = try container.decode([OrdersTableSuggestStop].self, forKey: .stops)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.coordinatorLabels, forKey: .coordinatorLabels)
        try container.encode(self.executorLabels, forKey: .executorLabels)
        try container.encodeIfPresent(self.flight, forKey: .flight)
        try container.encode(self.orders, forKey: .orders)
        try container.encodeIfPresent(self.referenceText, forKey: .referenceText)
        try container.encode(self.stops, forKey: .stops)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case coordinatorLabels = "coordinator_labels"
        case executorLabels = "executor_labels"
        case flight
        case orders
        case referenceText = "reference_text"
        case stops
    }
}