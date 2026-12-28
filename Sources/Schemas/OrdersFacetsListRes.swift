import Foundation

/// Each field matches the `OrdersForProvidersFilters` field it counts; most common first.
public struct OrdersFacetsListRes: Codable, Hashable, Sendable {
    /// Counted on orders the caller coordinates.
    public let coordinatorAssignedUserIds: [CoordinatorAssignedUserFacetCount]
    /// Counted on orders the caller coordinates.
    public let coordinatorLabels: [LabelFacetCount]
    /// Orders with one of the caller's legs carrying the label.
    public let executorLabels: [LabelFacetCount]
    /// Orders with one of the caller's legs in the status.
    public let executorTaskGroupStatuses: [TaskGroupStatusFacetCount]
    public let orderClassificationByTaskGroupType: [TaskGroupTypeFacetCount]
    public let orderStatuses: [OrderStatusFacetCount]
    public let serviceLines: [ServiceLineFacetCount]
    /// On- and off-CHRT shippers, counted on orders the caller coordinates.
    public let shippers: [ShipperFacetCount]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        coordinatorAssignedUserIds: [CoordinatorAssignedUserFacetCount],
        coordinatorLabels: [LabelFacetCount],
        executorLabels: [LabelFacetCount],
        executorTaskGroupStatuses: [TaskGroupStatusFacetCount],
        orderClassificationByTaskGroupType: [TaskGroupTypeFacetCount],
        orderStatuses: [OrderStatusFacetCount],
        serviceLines: [ServiceLineFacetCount],
        shippers: [ShipperFacetCount],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.coordinatorAssignedUserIds = coordinatorAssignedUserIds
        self.coordinatorLabels = coordinatorLabels
        self.executorLabels = executorLabels
        self.executorTaskGroupStatuses = executorTaskGroupStatuses
        self.orderClassificationByTaskGroupType = orderClassificationByTaskGroupType
        self.orderStatuses = orderStatuses
        self.serviceLines = serviceLines
        self.shippers = shippers
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.coordinatorAssignedUserIds = try container.decode([CoordinatorAssignedUserFacetCount].self, forKey: .coordinatorAssignedUserIds)
        self.coordinatorLabels = try container.decode([LabelFacetCount].self, forKey: .coordinatorLabels)
        self.executorLabels = try container.decode([LabelFacetCount].self, forKey: .executorLabels)
        self.executorTaskGroupStatuses = try container.decode([TaskGroupStatusFacetCount].self, forKey: .executorTaskGroupStatuses)
        self.orderClassificationByTaskGroupType = try container.decode([TaskGroupTypeFacetCount].self, forKey: .orderClassificationByTaskGroupType)
        self.orderStatuses = try container.decode([OrderStatusFacetCount].self, forKey: .orderStatuses)
        self.serviceLines = try container.decode([ServiceLineFacetCount].self, forKey: .serviceLines)
        self.shippers = try container.decode([ShipperFacetCount].self, forKey: .shippers)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.coordinatorAssignedUserIds, forKey: .coordinatorAssignedUserIds)
        try container.encode(self.coordinatorLabels, forKey: .coordinatorLabels)
        try container.encode(self.executorLabels, forKey: .executorLabels)
        try container.encode(self.executorTaskGroupStatuses, forKey: .executorTaskGroupStatuses)
        try container.encode(self.orderClassificationByTaskGroupType, forKey: .orderClassificationByTaskGroupType)
        try container.encode(self.orderStatuses, forKey: .orderStatuses)
        try container.encode(self.serviceLines, forKey: .serviceLines)
        try container.encode(self.shippers, forKey: .shippers)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case coordinatorAssignedUserIds = "coordinator_assigned_user_ids"
        case coordinatorLabels = "coordinator_labels"
        case executorLabels = "executor_labels"
        case executorTaskGroupStatuses = "executor_task_group_statuses"
        case orderClassificationByTaskGroupType = "order_classification_by_task_group_type"
        case orderStatuses = "order_statuses"
        case serviceLines = "service_lines"
        case shippers
    }
}