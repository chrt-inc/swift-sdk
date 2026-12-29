import Foundation

/// Every supplied field narrows the rows. An empty list or `None` doesn't filter.
///
/// Values in one list are OR: `order_statuses: ["staged", "in_progress"]` matches either.
/// Fields are AND: adding `service_lines: ["routed"]` keeps only routed ones of those.
public struct OrdersForProvidersFilters: Codable, Hashable, Sendable {
    /// Matches orders the caller's org coordinates assigned to any of these users.
    public let coordinatorAssignedUserIds: [String]?
    /// Matches orders the caller's org coordinates assigned to any of these departments.
    public let coordinatorDepartmentIds: [String]?
    /// Matches orders the caller's org coordinates that have any of these labels. Exact match: `Rush` doesn't match `rush` or `Rush AM`.
    public let coordinatorLabels: [String]?
    /// Matches orders coordinated by any of these orgs. Example: an executor passing `[Zed]` gets the orders Zed coordinates where the executor runs a task group.
    public let coordinatorOrgIds: [String]?
    /// Matches orders the caller's org coordinates billed to any of these shipper accounts.
    public let coordinatorShipperAccountIds: [String]?
    /// Matches a task group the caller's org executes that is assigned to any of these departments.
    public let executorDepartmentIds: [String]?
    /// Matches a task group the caller's org executes that is assigned to any of these drivers.
    public let executorDriverIds: [String]?
    /// Matches a task group the caller's org executes that has any of these labels. Exact match: `Rush` doesn't match `rush` or `Rush AM`.
    public let executorLabels: [String]?
    /// Matches the status of a task group the caller's org executes. Other executors' task groups never match.
    public let executorTaskGroupStatuses: [TaskGroupStatusEnum1]?
    /// Matches orders with a task group executed by any of these parties. The caller's own org always matches its own task groups. Another executor matches only on orders the caller's org coordinates. Example: the caller coordinates order A (leg run by Acme) and runs a leg on order B (other leg run by Acme). `executors: [Acme]` returns A only; `executors: [caller's org]` returns B.
    public let executors: [OrdersForProvidersPartyRef]?
    /// Matches orders with a task group on this flight. On orders the caller's org coordinates, any task group counts. On other orders, only task groups the caller's org executes count.
    public let flight: OrdersForProvidersFlightFilter?
    /// `true`: orders with at least one invoice. `false`: orders with none.
    public let hasInvoice: Bool?
    /// Matches the order's one classification: OBC if any task group is OBC, else cargo-on-flight if any is, else ground.
    public let orderClassificationByTaskGroupType: [TaskGroupTypeEnum1]?
    /// Only these orders.
    public let orderIds: [String]?
    /// Matches the order's status.
    public let orderStatuses: [OrderStatusEnum1]?
    /// `coordinator`: only orders the caller's org coordinates. `executor`: only orders where the caller's org executes a task group. Omit for both.
    public let providerRole: OrderProviderRoleEnum?
    /// Matches orders whose short ID, off-CHRT reference ID, AWB number, or task or task group short ID equals or starts with this text. Ignores case and punctuation: `po-2026` matches `PO2026.A`, `1234567890` matches task `12345-67890`. A prefix needs 3+ characters. An executor matches only task IDs on its own task groups. More than 1000 matching orders returns 422.
    public let referenceText: String?
    /// Matches the order's service line.
    public let serviceLines: [ServiceLineEnum]?
    /// Matches orders the caller's org coordinates whose shipper is any of these.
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