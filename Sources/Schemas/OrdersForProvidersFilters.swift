import Foundation

/// Empty lists impose no constraint; values in one list match any of them.
///
/// Filters on private fields match only if the caller's organization can see
/// the field on that order.
public struct OrdersForProvidersFilters: Codable, Hashable, Sendable {
    public let coordinatorAssignedUserIds: [String]?
    public let coordinatorDepartmentIds: [String]?
    /// Matches any supplied label exactly, only on orders the caller's organization coordinates.
    public let coordinatorLabels: [String]?
    public let coordinatorOrgIds: [String]?
    public let coordinatorShipperAccountIds: [String]?
    public let executorDepartmentIds: [String]?
    /// Matches any of these drivers, on a task group the caller's organization executes.
    public let executorDriverIds: [String]?
    /// Matches any supplied label exactly, on a task group the caller's organization executes.
    public let executorLabels: [String]?
    /// Matches task groups executed by the caller's organization.
    public let executorTaskGroupStatuses: [TaskGroupStatusEnum1]?
    /// Matches an order with a task group executed by any of these parties. The caller's own organization matches its task groups on any visible order; other executors match only on orders the caller's organization coordinates.
    public let executors: [OrdersForProvidersPartyRef]?
    /// Matches a visible task group flying this flight: any task group on an order the caller's organization coordinates, or one it executes.
    public let flight: OrdersForProvidersFlightFilter?
    public let hasInvoice: Bool?
    public let orderClassificationByTaskGroupType: [TaskGroupTypeEnum1]?
    public let orderIds: [String]?
    /// Matches the order's status.
    public let orderStatuses: [OrderStatusEnum1]?
    /// Role of the caller's organization on the order. Omit to include both roles.
    public let providerRole: OrderProviderRoleEnum?
    /// Matches an order whose short ID, off-CHRT reference ID, or AWB number equals or starts with this text (3+ characters), ignoring case and punctuation, as in `GET /shipping/orders/search/v1`. Searched on every request, so new orders match; over 1000 matching orders returns 422.
    public let referenceText: String?
    public let serviceLines: [ServiceLineEnum]?
    public let shippers: [OrdersForProvidersPartyRef]?
    /// Range on one order lifecycle timestamp.
    public let timeRange: OrdersForProvidersOrderTimeRange?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        coordinatorAssignedUserIds: [String]? = nil,
        coordinatorDepartmentIds: [String]? = nil,
        coordinatorLabels: [String]? = nil,
        coordinatorOrgIds: [String]? = nil,
        coordinatorShipperAccountIds: [String]? = nil,
        executorDepartmentIds: [String]? = nil,
        executorDriverIds: [String]? = nil,
        executorLabels: [String]? = nil,
        executorTaskGroupStatuses: [TaskGroupStatusEnum1]? = nil,
        executors: [OrdersForProvidersPartyRef]? = nil,
        flight: OrdersForProvidersFlightFilter? = nil,
        hasInvoice: Bool? = nil,
        orderClassificationByTaskGroupType: [TaskGroupTypeEnum1]? = nil,
        orderIds: [String]? = nil,
        orderStatuses: [OrderStatusEnum1]? = nil,
        providerRole: OrderProviderRoleEnum? = nil,
        referenceText: String? = nil,
        serviceLines: [ServiceLineEnum]? = nil,
        shippers: [OrdersForProvidersPartyRef]? = nil,
        timeRange: OrdersForProvidersOrderTimeRange? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.coordinatorAssignedUserIds = coordinatorAssignedUserIds
        self.coordinatorDepartmentIds = coordinatorDepartmentIds
        self.coordinatorLabels = coordinatorLabels
        self.coordinatorOrgIds = coordinatorOrgIds
        self.coordinatorShipperAccountIds = coordinatorShipperAccountIds
        self.executorDepartmentIds = executorDepartmentIds
        self.executorDriverIds = executorDriverIds
        self.executorLabels = executorLabels
        self.executorTaskGroupStatuses = executorTaskGroupStatuses
        self.executors = executors
        self.flight = flight
        self.hasInvoice = hasInvoice
        self.orderClassificationByTaskGroupType = orderClassificationByTaskGroupType
        self.orderIds = orderIds
        self.orderStatuses = orderStatuses
        self.providerRole = providerRole
        self.referenceText = referenceText
        self.serviceLines = serviceLines
        self.shippers = shippers
        self.timeRange = timeRange
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.coordinatorAssignedUserIds = try container.decodeIfPresent([String].self, forKey: .coordinatorAssignedUserIds)
        self.coordinatorDepartmentIds = try container.decodeIfPresent([String].self, forKey: .coordinatorDepartmentIds)
        self.coordinatorLabels = try container.decodeIfPresent([String].self, forKey: .coordinatorLabels)
        self.coordinatorOrgIds = try container.decodeIfPresent([String].self, forKey: .coordinatorOrgIds)
        self.coordinatorShipperAccountIds = try container.decodeIfPresent([String].self, forKey: .coordinatorShipperAccountIds)
        self.executorDepartmentIds = try container.decodeIfPresent([String].self, forKey: .executorDepartmentIds)
        self.executorDriverIds = try container.decodeIfPresent([String].self, forKey: .executorDriverIds)
        self.executorLabels = try container.decodeIfPresent([String].self, forKey: .executorLabels)
        self.executorTaskGroupStatuses = try container.decodeIfPresent([TaskGroupStatusEnum1].self, forKey: .executorTaskGroupStatuses)
        self.executors = try container.decodeIfPresent([OrdersForProvidersPartyRef].self, forKey: .executors)
        self.flight = try container.decodeIfPresent(OrdersForProvidersFlightFilter.self, forKey: .flight)
        self.hasInvoice = try container.decodeIfPresent(Bool.self, forKey: .hasInvoice)
        self.orderClassificationByTaskGroupType = try container.decodeIfPresent([TaskGroupTypeEnum1].self, forKey: .orderClassificationByTaskGroupType)
        self.orderIds = try container.decodeIfPresent([String].self, forKey: .orderIds)
        self.orderStatuses = try container.decodeIfPresent([OrderStatusEnum1].self, forKey: .orderStatuses)
        self.providerRole = try container.decodeIfPresent(OrderProviderRoleEnum.self, forKey: .providerRole)
        self.referenceText = try container.decodeIfPresent(String.self, forKey: .referenceText)
        self.serviceLines = try container.decodeIfPresent([ServiceLineEnum].self, forKey: .serviceLines)
        self.shippers = try container.decodeIfPresent([OrdersForProvidersPartyRef].self, forKey: .shippers)
        self.timeRange = try container.decodeIfPresent(OrdersForProvidersOrderTimeRange.self, forKey: .timeRange)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.coordinatorAssignedUserIds, forKey: .coordinatorAssignedUserIds)
        try container.encodeIfPresent(self.coordinatorDepartmentIds, forKey: .coordinatorDepartmentIds)
        try container.encodeIfPresent(self.coordinatorLabels, forKey: .coordinatorLabels)
        try container.encodeIfPresent(self.coordinatorOrgIds, forKey: .coordinatorOrgIds)
        try container.encodeIfPresent(self.coordinatorShipperAccountIds, forKey: .coordinatorShipperAccountIds)
        try container.encodeIfPresent(self.executorDepartmentIds, forKey: .executorDepartmentIds)
        try container.encodeIfPresent(self.executorDriverIds, forKey: .executorDriverIds)
        try container.encodeIfPresent(self.executorLabels, forKey: .executorLabels)
        try container.encodeIfPresent(self.executorTaskGroupStatuses, forKey: .executorTaskGroupStatuses)
        try container.encodeIfPresent(self.executors, forKey: .executors)
        try container.encodeIfPresent(self.flight, forKey: .flight)
        try container.encodeIfPresent(self.hasInvoice, forKey: .hasInvoice)
        try container.encodeIfPresent(self.orderClassificationByTaskGroupType, forKey: .orderClassificationByTaskGroupType)
        try container.encodeIfPresent(self.orderIds, forKey: .orderIds)
        try container.encodeIfPresent(self.orderStatuses, forKey: .orderStatuses)
        try container.encodeIfPresent(self.providerRole, forKey: .providerRole)
        try container.encodeIfPresent(self.referenceText, forKey: .referenceText)
        try container.encodeIfPresent(self.serviceLines, forKey: .serviceLines)
        try container.encodeIfPresent(self.shippers, forKey: .shippers)
        try container.encodeIfPresent(self.timeRange, forKey: .timeRange)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case coordinatorAssignedUserIds = "coordinator_assigned_user_ids"
        case coordinatorDepartmentIds = "coordinator_department_ids"
        case coordinatorLabels = "coordinator_labels"
        case coordinatorOrgIds = "coordinator_org_ids"
        case coordinatorShipperAccountIds = "coordinator_shipper_account_ids"
        case executorDepartmentIds = "executor_department_ids"
        case executorDriverIds = "executor_driver_ids"
        case executorLabels = "executor_labels"
        case executorTaskGroupStatuses = "executor_task_group_statuses"
        case executors
        case flight
        case hasInvoice = "has_invoice"
        case orderClassificationByTaskGroupType = "order_classification_by_task_group_type"
        case orderIds = "order_ids"
        case orderStatuses = "order_statuses"
        case providerRole = "provider_role"
        case referenceText = "reference_text"
        case serviceLines = "service_lines"
        case shippers
        case timeRange = "time_range"
    }
}