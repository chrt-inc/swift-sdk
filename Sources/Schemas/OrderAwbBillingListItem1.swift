import Foundation

public struct OrderAwbBillingListItem1: Codable, Hashable, Sendable {
    /// IATA Air Waybill number: 3-digit airline prefix + 8-digit serial, e.g. '020-12345678'.
    public let awbNumber: String
    public let completedAtTimestamp: Date?
    public let lastDeliveryTaskCompletedAtTimestamp: Date?
    public let orderId: String
    public let orderShortId: String
    public let orderStatus: OrderStatusEnum1
    public let taskGroupId: String
    public let taskGroupShortId: String
    public let taskGroupType: TaskGroupTypeEnum1
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        awbNumber: String,
        completedAtTimestamp: Date? = nil,
        lastDeliveryTaskCompletedAtTimestamp: Date? = nil,
        orderId: String,
        orderShortId: String,
        orderStatus: OrderStatusEnum1,
        taskGroupId: String,
        taskGroupShortId: String,
        taskGroupType: TaskGroupTypeEnum1,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.awbNumber = awbNumber
        self.completedAtTimestamp = completedAtTimestamp
        self.lastDeliveryTaskCompletedAtTimestamp = lastDeliveryTaskCompletedAtTimestamp
        self.orderId = orderId
        self.orderShortId = orderShortId
        self.orderStatus = orderStatus
        self.taskGroupId = taskGroupId
        self.taskGroupShortId = taskGroupShortId
        self.taskGroupType = taskGroupType
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.awbNumber = try container.decode(String.self, forKey: .awbNumber)
        self.completedAtTimestamp = try container.decodeIfPresent(Date.self, forKey: .completedAtTimestamp)
        self.lastDeliveryTaskCompletedAtTimestamp = try container.decodeIfPresent(Date.self, forKey: .lastDeliveryTaskCompletedAtTimestamp)
        self.orderId = try container.decode(String.self, forKey: .orderId)
        self.orderShortId = try container.decode(String.self, forKey: .orderShortId)
        self.orderStatus = try container.decode(OrderStatusEnum1.self, forKey: .orderStatus)
        self.taskGroupId = try container.decode(String.self, forKey: .taskGroupId)
        self.taskGroupShortId = try container.decode(String.self, forKey: .taskGroupShortId)
        self.taskGroupType = try container.decode(TaskGroupTypeEnum1.self, forKey: .taskGroupType)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.awbNumber, forKey: .awbNumber)
        try container.encodeIfPresent(self.completedAtTimestamp, forKey: .completedAtTimestamp)
        try container.encodeIfPresent(self.lastDeliveryTaskCompletedAtTimestamp, forKey: .lastDeliveryTaskCompletedAtTimestamp)
        try container.encode(self.orderId, forKey: .orderId)
        try container.encode(self.orderShortId, forKey: .orderShortId)
        try container.encode(self.orderStatus, forKey: .orderStatus)
        try container.encode(self.taskGroupId, forKey: .taskGroupId)
        try container.encode(self.taskGroupShortId, forKey: .taskGroupShortId)
        try container.encode(self.taskGroupType, forKey: .taskGroupType)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case awbNumber = "awb_number"
        case completedAtTimestamp = "completed_at_timestamp"
        case lastDeliveryTaskCompletedAtTimestamp = "last_delivery_task_completed_at_timestamp"
        case orderId = "order_id"
        case orderShortId = "order_short_id"
        case orderStatus = "order_status"
        case taskGroupId = "task_group_id"
        case taskGroupShortId = "task_group_short_id"
        case taskGroupType = "task_group_type"
    }
}