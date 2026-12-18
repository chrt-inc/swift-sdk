import Foundation

/// Order timestamp comparisons: `_gte` and `_lte` are inclusive; `_lt` is exclusive.
public struct OrdersForProvidersOrderTimes: Codable, Hashable, Sendable {
    public let cancelledAtTimestampGte: OrdersForProvidersFixedTime?
    public let cancelledAtTimestampLt: OrdersForProvidersFixedTime?
    public let cancelledAtTimestampLte: OrdersForProvidersFixedTime?
    public let completedAtTimestampGte: OrdersForProvidersFixedTime?
    public let completedAtTimestampLt: OrdersForProvidersFixedTime?
    public let completedAtTimestampLte: OrdersForProvidersFixedTime?
    public let draftStartedAtTimestampGte: OrdersForProvidersFixedTime?
    public let draftStartedAtTimestampLt: OrdersForProvidersFixedTime?
    public let draftStartedAtTimestampLte: OrdersForProvidersFixedTime?
    public let exceptionAtTimestampGte: OrdersForProvidersFixedTime?
    public let exceptionAtTimestampLt: OrdersForProvidersFixedTime?
    public let exceptionAtTimestampLte: OrdersForProvidersFixedTime?
    public let inProgressAtTimestampGte: OrdersForProvidersFixedTime?
    public let inProgressAtTimestampLt: OrdersForProvidersFixedTime?
    public let inProgressAtTimestampLte: OrdersForProvidersFixedTime?
    public let lastDeliveryTaskCompletedAtTimestampGte: OrdersForProvidersFixedTime?
    public let lastDeliveryTaskCompletedAtTimestampLt: OrdersForProvidersFixedTime?
    public let lastDeliveryTaskCompletedAtTimestampLte: OrdersForProvidersFixedTime?
    public let stagedAtTimestampGte: OrdersForProvidersFixedTime?
    public let stagedAtTimestampLt: OrdersForProvidersFixedTime?
    public let stagedAtTimestampLte: OrdersForProvidersFixedTime?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        cancelledAtTimestampGte: OrdersForProvidersFixedTime? = nil,
        cancelledAtTimestampLt: OrdersForProvidersFixedTime? = nil,
        cancelledAtTimestampLte: OrdersForProvidersFixedTime? = nil,
        completedAtTimestampGte: OrdersForProvidersFixedTime? = nil,
        completedAtTimestampLt: OrdersForProvidersFixedTime? = nil,
        completedAtTimestampLte: OrdersForProvidersFixedTime? = nil,
        draftStartedAtTimestampGte: OrdersForProvidersFixedTime? = nil,
        draftStartedAtTimestampLt: OrdersForProvidersFixedTime? = nil,
        draftStartedAtTimestampLte: OrdersForProvidersFixedTime? = nil,
        exceptionAtTimestampGte: OrdersForProvidersFixedTime? = nil,
        exceptionAtTimestampLt: OrdersForProvidersFixedTime? = nil,
        exceptionAtTimestampLte: OrdersForProvidersFixedTime? = nil,
        inProgressAtTimestampGte: OrdersForProvidersFixedTime? = nil,
        inProgressAtTimestampLt: OrdersForProvidersFixedTime? = nil,
        inProgressAtTimestampLte: OrdersForProvidersFixedTime? = nil,
        lastDeliveryTaskCompletedAtTimestampGte: OrdersForProvidersFixedTime? = nil,
        lastDeliveryTaskCompletedAtTimestampLt: OrdersForProvidersFixedTime? = nil,
        lastDeliveryTaskCompletedAtTimestampLte: OrdersForProvidersFixedTime? = nil,
        stagedAtTimestampGte: OrdersForProvidersFixedTime? = nil,
        stagedAtTimestampLt: OrdersForProvidersFixedTime? = nil,
        stagedAtTimestampLte: OrdersForProvidersFixedTime? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.cancelledAtTimestampGte = cancelledAtTimestampGte
        self.cancelledAtTimestampLt = cancelledAtTimestampLt
        self.cancelledAtTimestampLte = cancelledAtTimestampLte
        self.completedAtTimestampGte = completedAtTimestampGte
        self.completedAtTimestampLt = completedAtTimestampLt
        self.completedAtTimestampLte = completedAtTimestampLte
        self.draftStartedAtTimestampGte = draftStartedAtTimestampGte
        self.draftStartedAtTimestampLt = draftStartedAtTimestampLt
        self.draftStartedAtTimestampLte = draftStartedAtTimestampLte
        self.exceptionAtTimestampGte = exceptionAtTimestampGte
        self.exceptionAtTimestampLt = exceptionAtTimestampLt
        self.exceptionAtTimestampLte = exceptionAtTimestampLte
        self.inProgressAtTimestampGte = inProgressAtTimestampGte
        self.inProgressAtTimestampLt = inProgressAtTimestampLt
        self.inProgressAtTimestampLte = inProgressAtTimestampLte
        self.lastDeliveryTaskCompletedAtTimestampGte = lastDeliveryTaskCompletedAtTimestampGte
        self.lastDeliveryTaskCompletedAtTimestampLt = lastDeliveryTaskCompletedAtTimestampLt
        self.lastDeliveryTaskCompletedAtTimestampLte = lastDeliveryTaskCompletedAtTimestampLte
        self.stagedAtTimestampGte = stagedAtTimestampGte
        self.stagedAtTimestampLt = stagedAtTimestampLt
        self.stagedAtTimestampLte = stagedAtTimestampLte
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.cancelledAtTimestampGte = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .cancelledAtTimestampGte)
        self.cancelledAtTimestampLt = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .cancelledAtTimestampLt)
        self.cancelledAtTimestampLte = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .cancelledAtTimestampLte)
        self.completedAtTimestampGte = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .completedAtTimestampGte)
        self.completedAtTimestampLt = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .completedAtTimestampLt)
        self.completedAtTimestampLte = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .completedAtTimestampLte)
        self.draftStartedAtTimestampGte = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .draftStartedAtTimestampGte)
        self.draftStartedAtTimestampLt = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .draftStartedAtTimestampLt)
        self.draftStartedAtTimestampLte = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .draftStartedAtTimestampLte)
        self.exceptionAtTimestampGte = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .exceptionAtTimestampGte)
        self.exceptionAtTimestampLt = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .exceptionAtTimestampLt)
        self.exceptionAtTimestampLte = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .exceptionAtTimestampLte)
        self.inProgressAtTimestampGte = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .inProgressAtTimestampGte)
        self.inProgressAtTimestampLt = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .inProgressAtTimestampLt)
        self.inProgressAtTimestampLte = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .inProgressAtTimestampLte)
        self.lastDeliveryTaskCompletedAtTimestampGte = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .lastDeliveryTaskCompletedAtTimestampGte)
        self.lastDeliveryTaskCompletedAtTimestampLt = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .lastDeliveryTaskCompletedAtTimestampLt)
        self.lastDeliveryTaskCompletedAtTimestampLte = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .lastDeliveryTaskCompletedAtTimestampLte)
        self.stagedAtTimestampGte = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .stagedAtTimestampGte)
        self.stagedAtTimestampLt = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .stagedAtTimestampLt)
        self.stagedAtTimestampLte = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .stagedAtTimestampLte)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.cancelledAtTimestampGte, forKey: .cancelledAtTimestampGte)
        try container.encodeIfPresent(self.cancelledAtTimestampLt, forKey: .cancelledAtTimestampLt)
        try container.encodeIfPresent(self.cancelledAtTimestampLte, forKey: .cancelledAtTimestampLte)
        try container.encodeIfPresent(self.completedAtTimestampGte, forKey: .completedAtTimestampGte)
        try container.encodeIfPresent(self.completedAtTimestampLt, forKey: .completedAtTimestampLt)
        try container.encodeIfPresent(self.completedAtTimestampLte, forKey: .completedAtTimestampLte)
        try container.encodeIfPresent(self.draftStartedAtTimestampGte, forKey: .draftStartedAtTimestampGte)
        try container.encodeIfPresent(self.draftStartedAtTimestampLt, forKey: .draftStartedAtTimestampLt)
        try container.encodeIfPresent(self.draftStartedAtTimestampLte, forKey: .draftStartedAtTimestampLte)
        try container.encodeIfPresent(self.exceptionAtTimestampGte, forKey: .exceptionAtTimestampGte)
        try container.encodeIfPresent(self.exceptionAtTimestampLt, forKey: .exceptionAtTimestampLt)
        try container.encodeIfPresent(self.exceptionAtTimestampLte, forKey: .exceptionAtTimestampLte)
        try container.encodeIfPresent(self.inProgressAtTimestampGte, forKey: .inProgressAtTimestampGte)
        try container.encodeIfPresent(self.inProgressAtTimestampLt, forKey: .inProgressAtTimestampLt)
        try container.encodeIfPresent(self.inProgressAtTimestampLte, forKey: .inProgressAtTimestampLte)
        try container.encodeIfPresent(self.lastDeliveryTaskCompletedAtTimestampGte, forKey: .lastDeliveryTaskCompletedAtTimestampGte)
        try container.encodeIfPresent(self.lastDeliveryTaskCompletedAtTimestampLt, forKey: .lastDeliveryTaskCompletedAtTimestampLt)
        try container.encodeIfPresent(self.lastDeliveryTaskCompletedAtTimestampLte, forKey: .lastDeliveryTaskCompletedAtTimestampLte)
        try container.encodeIfPresent(self.stagedAtTimestampGte, forKey: .stagedAtTimestampGte)
        try container.encodeIfPresent(self.stagedAtTimestampLt, forKey: .stagedAtTimestampLt)
        try container.encodeIfPresent(self.stagedAtTimestampLte, forKey: .stagedAtTimestampLte)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case cancelledAtTimestampGte = "cancelled_at_timestamp_gte"
        case cancelledAtTimestampLt = "cancelled_at_timestamp_lt"
        case cancelledAtTimestampLte = "cancelled_at_timestamp_lte"
        case completedAtTimestampGte = "completed_at_timestamp_gte"
        case completedAtTimestampLt = "completed_at_timestamp_lt"
        case completedAtTimestampLte = "completed_at_timestamp_lte"
        case draftStartedAtTimestampGte = "draft_started_at_timestamp_gte"
        case draftStartedAtTimestampLt = "draft_started_at_timestamp_lt"
        case draftStartedAtTimestampLte = "draft_started_at_timestamp_lte"
        case exceptionAtTimestampGte = "exception_at_timestamp_gte"
        case exceptionAtTimestampLt = "exception_at_timestamp_lt"
        case exceptionAtTimestampLte = "exception_at_timestamp_lte"
        case inProgressAtTimestampGte = "in_progress_at_timestamp_gte"
        case inProgressAtTimestampLt = "in_progress_at_timestamp_lt"
        case inProgressAtTimestampLte = "in_progress_at_timestamp_lte"
        case lastDeliveryTaskCompletedAtTimestampGte = "last_delivery_task_completed_at_timestamp_gte"
        case lastDeliveryTaskCompletedAtTimestampLt = "last_delivery_task_completed_at_timestamp_lt"
        case lastDeliveryTaskCompletedAtTimestampLte = "last_delivery_task_completed_at_timestamp_lte"
        case stagedAtTimestampGte = "staged_at_timestamp_gte"
        case stagedAtTimestampLt = "staged_at_timestamp_lt"
        case stagedAtTimestampLte = "staged_at_timestamp_lte"
    }
}