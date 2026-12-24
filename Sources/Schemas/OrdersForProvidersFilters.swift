import Foundation

/// Empty lists impose no constraint.
///
/// Filters on private fields match only if the caller's organization can see
/// the field on that order.
public struct OrdersForProvidersFilters: Codable, Hashable, Sendable {
    public let coordinatorAssignedUserIds: [String]?
    public let coordinatorDepartmentIds: [String]?
    /// Matches all supplied labels exactly, only on orders the caller's organization coordinates.
    public let coordinatorLabels: [String]?
    /// Must be a string starting with `org_`
    public let coordinatorOrgId: String?
    public let coordinatorShipperAccountIds: [String]?
    public let executorDepartmentIds: [String]?
    /// Matches all supplied labels exactly, on one task group the caller's organization executes.
    public let executorLabels: [String]?
    /// Must be a string starting with `org_`
    public let executorOrgId: String?
    /// Matches task groups executed by the caller's organization.
    public let executorTaskGroupStatuses: [TaskGroupStatusEnum1]?
    public let hasInvoice: Bool?
    public let offChrtExecutorOrgDataId: String?
    public let offChrtShipperOrgDataId: String?
    public let orderClassificationByTaskGroupType: [TaskGroupTypeEnum1]?
    public let orderIds: [String]?
    /// Matches the order's status.
    public let orderStatuses: [OrderStatusEnum1]?
    /// Role of the caller's organization on the order. Omit to include both roles.
    public let providerRole: OrderProviderRoleEnum?
    public let serviceLines: [ServiceLineEnum]?
    /// Must be a string starting with `org_`
    public let shipperOrgId: String?
    /// Range on one order lifecycle timestamp.
    public let timeRange: OrdersForProvidersOrderTimeRange?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        coordinatorAssignedUserIds: [String]? = nil,
        coordinatorDepartmentIds: [String]? = nil,
        coordinatorLabels: [String]? = nil,
        coordinatorOrgId: String? = nil,
        coordinatorShipperAccountIds: [String]? = nil,
        executorDepartmentIds: [String]? = nil,
        executorLabels: [String]? = nil,
        executorOrgId: String? = nil,
        executorTaskGroupStatuses: [TaskGroupStatusEnum1]? = nil,
        hasInvoice: Bool? = nil,
        offChrtExecutorOrgDataId: String? = nil,
        offChrtShipperOrgDataId: String? = nil,
        orderClassificationByTaskGroupType: [TaskGroupTypeEnum1]? = nil,
        orderIds: [String]? = nil,
        orderStatuses: [OrderStatusEnum1]? = nil,
        providerRole: OrderProviderRoleEnum? = nil,
        serviceLines: [ServiceLineEnum]? = nil,
        shipperOrgId: String? = nil,
        timeRange: OrdersForProvidersOrderTimeRange? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.coordinatorAssignedUserIds = coordinatorAssignedUserIds
        self.coordinatorDepartmentIds = coordinatorDepartmentIds
        self.coordinatorLabels = coordinatorLabels
        self.coordinatorOrgId = coordinatorOrgId
        self.coordinatorShipperAccountIds = coordinatorShipperAccountIds
        self.executorDepartmentIds = executorDepartmentIds
        self.executorLabels = executorLabels
        self.executorOrgId = executorOrgId
        self.executorTaskGroupStatuses = executorTaskGroupStatuses
        self.hasInvoice = hasInvoice
        self.offChrtExecutorOrgDataId = offChrtExecutorOrgDataId
        self.offChrtShipperOrgDataId = offChrtShipperOrgDataId
        self.orderClassificationByTaskGroupType = orderClassificationByTaskGroupType
        self.orderIds = orderIds
        self.orderStatuses = orderStatuses
        self.providerRole = providerRole
        self.serviceLines = serviceLines
        self.shipperOrgId = shipperOrgId
        self.timeRange = timeRange
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.coordinatorAssignedUserIds = try container.decodeIfPresent([String].self, forKey: .coordinatorAssignedUserIds)
        self.coordinatorDepartmentIds = try container.decodeIfPresent([String].self, forKey: .coordinatorDepartmentIds)
        self.coordinatorLabels = try container.decodeIfPresent([String].self, forKey: .coordinatorLabels)
        self.coordinatorOrgId = try container.decodeIfPresent(String.self, forKey: .coordinatorOrgId)
        self.coordinatorShipperAccountIds = try container.decodeIfPresent([String].self, forKey: .coordinatorShipperAccountIds)
        self.executorDepartmentIds = try container.decodeIfPresent([String].self, forKey: .executorDepartmentIds)
        self.executorLabels = try container.decodeIfPresent([String].self, forKey: .executorLabels)
        self.executorOrgId = try container.decodeIfPresent(String.self, forKey: .executorOrgId)
        self.executorTaskGroupStatuses = try container.decodeIfPresent([TaskGroupStatusEnum1].self, forKey: .executorTaskGroupStatuses)
        self.hasInvoice = try container.decodeIfPresent(Bool.self, forKey: .hasInvoice)
        self.offChrtExecutorOrgDataId = try container.decodeIfPresent(String.self, forKey: .offChrtExecutorOrgDataId)
        self.offChrtShipperOrgDataId = try container.decodeIfPresent(String.self, forKey: .offChrtShipperOrgDataId)
        self.orderClassificationByTaskGroupType = try container.decodeIfPresent([TaskGroupTypeEnum1].self, forKey: .orderClassificationByTaskGroupType)
        self.orderIds = try container.decodeIfPresent([String].self, forKey: .orderIds)
        self.orderStatuses = try container.decodeIfPresent([OrderStatusEnum1].self, forKey: .orderStatuses)
        self.providerRole = try container.decodeIfPresent(OrderProviderRoleEnum.self, forKey: .providerRole)
        self.serviceLines = try container.decodeIfPresent([ServiceLineEnum].self, forKey: .serviceLines)
        self.shipperOrgId = try container.decodeIfPresent(String.self, forKey: .shipperOrgId)
        self.timeRange = try container.decodeIfPresent(OrdersForProvidersOrderTimeRange.self, forKey: .timeRange)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.coordinatorAssignedUserIds, forKey: .coordinatorAssignedUserIds)
        try container.encodeIfPresent(self.coordinatorDepartmentIds, forKey: .coordinatorDepartmentIds)
        try container.encodeIfPresent(self.coordinatorLabels, forKey: .coordinatorLabels)
        try container.encodeIfPresent(self.coordinatorOrgId, forKey: .coordinatorOrgId)
        try container.encodeIfPresent(self.coordinatorShipperAccountIds, forKey: .coordinatorShipperAccountIds)
        try container.encodeIfPresent(self.executorDepartmentIds, forKey: .executorDepartmentIds)
        try container.encodeIfPresent(self.executorLabels, forKey: .executorLabels)
        try container.encodeIfPresent(self.executorOrgId, forKey: .executorOrgId)
        try container.encodeIfPresent(self.executorTaskGroupStatuses, forKey: .executorTaskGroupStatuses)
        try container.encodeIfPresent(self.hasInvoice, forKey: .hasInvoice)
        try container.encodeIfPresent(self.offChrtExecutorOrgDataId, forKey: .offChrtExecutorOrgDataId)
        try container.encodeIfPresent(self.offChrtShipperOrgDataId, forKey: .offChrtShipperOrgDataId)
        try container.encodeIfPresent(self.orderClassificationByTaskGroupType, forKey: .orderClassificationByTaskGroupType)
        try container.encodeIfPresent(self.orderIds, forKey: .orderIds)
        try container.encodeIfPresent(self.orderStatuses, forKey: .orderStatuses)
        try container.encodeIfPresent(self.providerRole, forKey: .providerRole)
        try container.encodeIfPresent(self.serviceLines, forKey: .serviceLines)
        try container.encodeIfPresent(self.shipperOrgId, forKey: .shipperOrgId)
        try container.encodeIfPresent(self.timeRange, forKey: .timeRange)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case coordinatorAssignedUserIds = "coordinator_assigned_user_ids"
        case coordinatorDepartmentIds = "coordinator_department_ids"
        case coordinatorLabels = "coordinator_labels"
        case coordinatorOrgId = "coordinator_org_id"
        case coordinatorShipperAccountIds = "coordinator_shipper_account_ids"
        case executorDepartmentIds = "executor_department_ids"
        case executorLabels = "executor_labels"
        case executorOrgId = "executor_org_id"
        case executorTaskGroupStatuses = "executor_task_group_statuses"
        case hasInvoice = "has_invoice"
        case offChrtExecutorOrgDataId = "off_chrt_executor_org_data_id"
        case offChrtShipperOrgDataId = "off_chrt_shipper_org_data_id"
        case orderClassificationByTaskGroupType = "order_classification_by_task_group_type"
        case orderIds = "order_ids"
        case orderStatuses = "order_statuses"
        case providerRole = "provider_role"
        case serviceLines = "service_lines"
        case shipperOrgId = "shipper_org_id"
        case timeRange = "time_range"
    }
}