import Foundation

/// Empty lists impose no constraint.
///
/// Timestamp bounds ending in `_gte` or `_lte` are inclusive; `_lt` is exclusive.
/// All supplied bounds apply. For a calendar day, use `_gte` at local midnight
/// and `_lt` at the following local midnight.
///
/// Filters on private fields match only if the caller's organization can see
/// the field on that order.
public struct OrdersForProvidersFilters: Codable, Hashable, Sendable {
    /// Exact AWB number.
    public let awbNumber: String?
    public let cancelledAtTimestampGte: OrdersForProvidersFilterTime?
    public let cancelledAtTimestampLt: OrdersForProvidersFilterTime?
    public let cancelledAtTimestampLte: OrdersForProvidersFilterTime?
    public let completedAtTimestampGte: OrdersForProvidersFilterTime?
    public let completedAtTimestampLt: OrdersForProvidersFilterTime?
    public let completedAtTimestampLte: OrdersForProvidersFilterTime?
    public let coordinatorAssignedUserIds: [String]?
    public let coordinatorDepartmentIds: [String]?
    /// Matches all supplied labels exactly, only on orders the caller's organization coordinates.
    public let coordinatorLabels: [String]?
    /// Must be a string starting with `org_`
    public let coordinatorOrgId: String?
    public let coordinatorShipperAccountIds: [String]?
    public let draftStartedAtTimestampGte: OrdersForProvidersFilterTime?
    public let draftStartedAtTimestampLt: OrdersForProvidersFilterTime?
    public let draftStartedAtTimestampLte: OrdersForProvidersFilterTime?
    public let exceptionAtTimestampGte: OrdersForProvidersFilterTime?
    public let exceptionAtTimestampLt: OrdersForProvidersFilterTime?
    public let exceptionAtTimestampLte: OrdersForProvidersFilterTime?
    public let executorDepartmentIds: [String]?
    /// Must be a string starting with `org_`
    public let executorOrgId: String?
    /// Matches task groups executed by the caller's organization, even when it also coordinates.
    public let executorTaskGroupStatuses: [TaskGroupStatusEnum1]?
    public let hasInvoice: Bool?
    public let inProgressAtTimestampGte: OrdersForProvidersFilterTime?
    public let inProgressAtTimestampLt: OrdersForProvidersFilterTime?
    public let inProgressAtTimestampLte: OrdersForProvidersFilterTime?
    public let lastDeliveryTaskCompletedAtTimestampGte: OrdersForProvidersFilterTime?
    public let lastDeliveryTaskCompletedAtTimestampLt: OrdersForProvidersFilterTime?
    public let lastDeliveryTaskCompletedAtTimestampLte: OrdersForProvidersFilterTime?
    public let offChrtExecutorOrgDataId: String?
    public let offChrtShipperOrgDataId: String?
    public let orderClassificationByTaskGroupType: [TaskGroupTypeEnum1]?
    public let orderIds: [String]?
    /// Role of the caller's organization on the order. Omit to include both roles.
    public let providerRole: OrderProviderRoleEnum?
    public let serviceLines: [ServiceLineEnum]?
    /// Must be a string starting with `org_`
    public let shipperOrgId: String?
    public let stagedAtTimestampGte: OrdersForProvidersFilterTime?
    public let stagedAtTimestampLt: OrdersForProvidersFilterTime?
    public let stagedAtTimestampLte: OrdersForProvidersFilterTime?
    /// Matches the order status when the caller's organization coordinates, or its own task-group statuses when it only executes.
    public let statuses: [StatusesItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        awbNumber: String? = nil,
        cancelledAtTimestampGte: OrdersForProvidersFilterTime? = nil,
        cancelledAtTimestampLt: OrdersForProvidersFilterTime? = nil,
        cancelledAtTimestampLte: OrdersForProvidersFilterTime? = nil,
        completedAtTimestampGte: OrdersForProvidersFilterTime? = nil,
        completedAtTimestampLt: OrdersForProvidersFilterTime? = nil,
        completedAtTimestampLte: OrdersForProvidersFilterTime? = nil,
        coordinatorAssignedUserIds: [String]? = nil,
        coordinatorDepartmentIds: [String]? = nil,
        coordinatorLabels: [String]? = nil,
        coordinatorOrgId: String? = nil,
        coordinatorShipperAccountIds: [String]? = nil,
        draftStartedAtTimestampGte: OrdersForProvidersFilterTime? = nil,
        draftStartedAtTimestampLt: OrdersForProvidersFilterTime? = nil,
        draftStartedAtTimestampLte: OrdersForProvidersFilterTime? = nil,
        exceptionAtTimestampGte: OrdersForProvidersFilterTime? = nil,
        exceptionAtTimestampLt: OrdersForProvidersFilterTime? = nil,
        exceptionAtTimestampLte: OrdersForProvidersFilterTime? = nil,
        executorDepartmentIds: [String]? = nil,
        executorOrgId: String? = nil,
        executorTaskGroupStatuses: [TaskGroupStatusEnum1]? = nil,
        hasInvoice: Bool? = nil,
        inProgressAtTimestampGte: OrdersForProvidersFilterTime? = nil,
        inProgressAtTimestampLt: OrdersForProvidersFilterTime? = nil,
        inProgressAtTimestampLte: OrdersForProvidersFilterTime? = nil,
        lastDeliveryTaskCompletedAtTimestampGte: OrdersForProvidersFilterTime? = nil,
        lastDeliveryTaskCompletedAtTimestampLt: OrdersForProvidersFilterTime? = nil,
        lastDeliveryTaskCompletedAtTimestampLte: OrdersForProvidersFilterTime? = nil,
        offChrtExecutorOrgDataId: String? = nil,
        offChrtShipperOrgDataId: String? = nil,
        orderClassificationByTaskGroupType: [TaskGroupTypeEnum1]? = nil,
        orderIds: [String]? = nil,
        providerRole: OrderProviderRoleEnum? = nil,
        serviceLines: [ServiceLineEnum]? = nil,
        shipperOrgId: String? = nil,
        stagedAtTimestampGte: OrdersForProvidersFilterTime? = nil,
        stagedAtTimestampLt: OrdersForProvidersFilterTime? = nil,
        stagedAtTimestampLte: OrdersForProvidersFilterTime? = nil,
        statuses: [StatusesItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.awbNumber = awbNumber
        self.cancelledAtTimestampGte = cancelledAtTimestampGte
        self.cancelledAtTimestampLt = cancelledAtTimestampLt
        self.cancelledAtTimestampLte = cancelledAtTimestampLte
        self.completedAtTimestampGte = completedAtTimestampGte
        self.completedAtTimestampLt = completedAtTimestampLt
        self.completedAtTimestampLte = completedAtTimestampLte
        self.coordinatorAssignedUserIds = coordinatorAssignedUserIds
        self.coordinatorDepartmentIds = coordinatorDepartmentIds
        self.coordinatorLabels = coordinatorLabels
        self.coordinatorOrgId = coordinatorOrgId
        self.coordinatorShipperAccountIds = coordinatorShipperAccountIds
        self.draftStartedAtTimestampGte = draftStartedAtTimestampGte
        self.draftStartedAtTimestampLt = draftStartedAtTimestampLt
        self.draftStartedAtTimestampLte = draftStartedAtTimestampLte
        self.exceptionAtTimestampGte = exceptionAtTimestampGte
        self.exceptionAtTimestampLt = exceptionAtTimestampLt
        self.exceptionAtTimestampLte = exceptionAtTimestampLte
        self.executorDepartmentIds = executorDepartmentIds
        self.executorOrgId = executorOrgId
        self.executorTaskGroupStatuses = executorTaskGroupStatuses
        self.hasInvoice = hasInvoice
        self.inProgressAtTimestampGte = inProgressAtTimestampGte
        self.inProgressAtTimestampLt = inProgressAtTimestampLt
        self.inProgressAtTimestampLte = inProgressAtTimestampLte
        self.lastDeliveryTaskCompletedAtTimestampGte = lastDeliveryTaskCompletedAtTimestampGte
        self.lastDeliveryTaskCompletedAtTimestampLt = lastDeliveryTaskCompletedAtTimestampLt
        self.lastDeliveryTaskCompletedAtTimestampLte = lastDeliveryTaskCompletedAtTimestampLte
        self.offChrtExecutorOrgDataId = offChrtExecutorOrgDataId
        self.offChrtShipperOrgDataId = offChrtShipperOrgDataId
        self.orderClassificationByTaskGroupType = orderClassificationByTaskGroupType
        self.orderIds = orderIds
        self.providerRole = providerRole
        self.serviceLines = serviceLines
        self.shipperOrgId = shipperOrgId
        self.stagedAtTimestampGte = stagedAtTimestampGte
        self.stagedAtTimestampLt = stagedAtTimestampLt
        self.stagedAtTimestampLte = stagedAtTimestampLte
        self.statuses = statuses
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.awbNumber = try container.decodeIfPresent(String.self, forKey: .awbNumber)
        self.cancelledAtTimestampGte = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .cancelledAtTimestampGte)
        self.cancelledAtTimestampLt = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .cancelledAtTimestampLt)
        self.cancelledAtTimestampLte = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .cancelledAtTimestampLte)
        self.completedAtTimestampGte = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .completedAtTimestampGte)
        self.completedAtTimestampLt = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .completedAtTimestampLt)
        self.completedAtTimestampLte = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .completedAtTimestampLte)
        self.coordinatorAssignedUserIds = try container.decodeIfPresent([String].self, forKey: .coordinatorAssignedUserIds)
        self.coordinatorDepartmentIds = try container.decodeIfPresent([String].self, forKey: .coordinatorDepartmentIds)
        self.coordinatorLabels = try container.decodeIfPresent([String].self, forKey: .coordinatorLabels)
        self.coordinatorOrgId = try container.decodeIfPresent(String.self, forKey: .coordinatorOrgId)
        self.coordinatorShipperAccountIds = try container.decodeIfPresent([String].self, forKey: .coordinatorShipperAccountIds)
        self.draftStartedAtTimestampGte = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .draftStartedAtTimestampGte)
        self.draftStartedAtTimestampLt = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .draftStartedAtTimestampLt)
        self.draftStartedAtTimestampLte = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .draftStartedAtTimestampLte)
        self.exceptionAtTimestampGte = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .exceptionAtTimestampGte)
        self.exceptionAtTimestampLt = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .exceptionAtTimestampLt)
        self.exceptionAtTimestampLte = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .exceptionAtTimestampLte)
        self.executorDepartmentIds = try container.decodeIfPresent([String].self, forKey: .executorDepartmentIds)
        self.executorOrgId = try container.decodeIfPresent(String.self, forKey: .executorOrgId)
        self.executorTaskGroupStatuses = try container.decodeIfPresent([TaskGroupStatusEnum1].self, forKey: .executorTaskGroupStatuses)
        self.hasInvoice = try container.decodeIfPresent(Bool.self, forKey: .hasInvoice)
        self.inProgressAtTimestampGte = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .inProgressAtTimestampGte)
        self.inProgressAtTimestampLt = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .inProgressAtTimestampLt)
        self.inProgressAtTimestampLte = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .inProgressAtTimestampLte)
        self.lastDeliveryTaskCompletedAtTimestampGte = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .lastDeliveryTaskCompletedAtTimestampGte)
        self.lastDeliveryTaskCompletedAtTimestampLt = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .lastDeliveryTaskCompletedAtTimestampLt)
        self.lastDeliveryTaskCompletedAtTimestampLte = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .lastDeliveryTaskCompletedAtTimestampLte)
        self.offChrtExecutorOrgDataId = try container.decodeIfPresent(String.self, forKey: .offChrtExecutorOrgDataId)
        self.offChrtShipperOrgDataId = try container.decodeIfPresent(String.self, forKey: .offChrtShipperOrgDataId)
        self.orderClassificationByTaskGroupType = try container.decodeIfPresent([TaskGroupTypeEnum1].self, forKey: .orderClassificationByTaskGroupType)
        self.orderIds = try container.decodeIfPresent([String].self, forKey: .orderIds)
        self.providerRole = try container.decodeIfPresent(OrderProviderRoleEnum.self, forKey: .providerRole)
        self.serviceLines = try container.decodeIfPresent([ServiceLineEnum].self, forKey: .serviceLines)
        self.shipperOrgId = try container.decodeIfPresent(String.self, forKey: .shipperOrgId)
        self.stagedAtTimestampGte = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .stagedAtTimestampGte)
        self.stagedAtTimestampLt = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .stagedAtTimestampLt)
        self.stagedAtTimestampLte = try container.decodeIfPresent(OrdersForProvidersFilterTime.self, forKey: .stagedAtTimestampLte)
        self.statuses = try container.decodeIfPresent([StatusesItem].self, forKey: .statuses)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.awbNumber, forKey: .awbNumber)
        try container.encodeIfPresent(self.cancelledAtTimestampGte, forKey: .cancelledAtTimestampGte)
        try container.encodeIfPresent(self.cancelledAtTimestampLt, forKey: .cancelledAtTimestampLt)
        try container.encodeIfPresent(self.cancelledAtTimestampLte, forKey: .cancelledAtTimestampLte)
        try container.encodeIfPresent(self.completedAtTimestampGte, forKey: .completedAtTimestampGte)
        try container.encodeIfPresent(self.completedAtTimestampLt, forKey: .completedAtTimestampLt)
        try container.encodeIfPresent(self.completedAtTimestampLte, forKey: .completedAtTimestampLte)
        try container.encodeIfPresent(self.coordinatorAssignedUserIds, forKey: .coordinatorAssignedUserIds)
        try container.encodeIfPresent(self.coordinatorDepartmentIds, forKey: .coordinatorDepartmentIds)
        try container.encodeIfPresent(self.coordinatorLabels, forKey: .coordinatorLabels)
        try container.encodeIfPresent(self.coordinatorOrgId, forKey: .coordinatorOrgId)
        try container.encodeIfPresent(self.coordinatorShipperAccountIds, forKey: .coordinatorShipperAccountIds)
        try container.encodeIfPresent(self.draftStartedAtTimestampGte, forKey: .draftStartedAtTimestampGte)
        try container.encodeIfPresent(self.draftStartedAtTimestampLt, forKey: .draftStartedAtTimestampLt)
        try container.encodeIfPresent(self.draftStartedAtTimestampLte, forKey: .draftStartedAtTimestampLte)
        try container.encodeIfPresent(self.exceptionAtTimestampGte, forKey: .exceptionAtTimestampGte)
        try container.encodeIfPresent(self.exceptionAtTimestampLt, forKey: .exceptionAtTimestampLt)
        try container.encodeIfPresent(self.exceptionAtTimestampLte, forKey: .exceptionAtTimestampLte)
        try container.encodeIfPresent(self.executorDepartmentIds, forKey: .executorDepartmentIds)
        try container.encodeIfPresent(self.executorOrgId, forKey: .executorOrgId)
        try container.encodeIfPresent(self.executorTaskGroupStatuses, forKey: .executorTaskGroupStatuses)
        try container.encodeIfPresent(self.hasInvoice, forKey: .hasInvoice)
        try container.encodeIfPresent(self.inProgressAtTimestampGte, forKey: .inProgressAtTimestampGte)
        try container.encodeIfPresent(self.inProgressAtTimestampLt, forKey: .inProgressAtTimestampLt)
        try container.encodeIfPresent(self.inProgressAtTimestampLte, forKey: .inProgressAtTimestampLte)
        try container.encodeIfPresent(self.lastDeliveryTaskCompletedAtTimestampGte, forKey: .lastDeliveryTaskCompletedAtTimestampGte)
        try container.encodeIfPresent(self.lastDeliveryTaskCompletedAtTimestampLt, forKey: .lastDeliveryTaskCompletedAtTimestampLt)
        try container.encodeIfPresent(self.lastDeliveryTaskCompletedAtTimestampLte, forKey: .lastDeliveryTaskCompletedAtTimestampLte)
        try container.encodeIfPresent(self.offChrtExecutorOrgDataId, forKey: .offChrtExecutorOrgDataId)
        try container.encodeIfPresent(self.offChrtShipperOrgDataId, forKey: .offChrtShipperOrgDataId)
        try container.encodeIfPresent(self.orderClassificationByTaskGroupType, forKey: .orderClassificationByTaskGroupType)
        try container.encodeIfPresent(self.orderIds, forKey: .orderIds)
        try container.encodeIfPresent(self.providerRole, forKey: .providerRole)
        try container.encodeIfPresent(self.serviceLines, forKey: .serviceLines)
        try container.encodeIfPresent(self.shipperOrgId, forKey: .shipperOrgId)
        try container.encodeIfPresent(self.stagedAtTimestampGte, forKey: .stagedAtTimestampGte)
        try container.encodeIfPresent(self.stagedAtTimestampLt, forKey: .stagedAtTimestampLt)
        try container.encodeIfPresent(self.stagedAtTimestampLte, forKey: .stagedAtTimestampLte)
        try container.encodeIfPresent(self.statuses, forKey: .statuses)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case awbNumber = "awb_number"
        case cancelledAtTimestampGte = "cancelled_at_timestamp_gte"
        case cancelledAtTimestampLt = "cancelled_at_timestamp_lt"
        case cancelledAtTimestampLte = "cancelled_at_timestamp_lte"
        case completedAtTimestampGte = "completed_at_timestamp_gte"
        case completedAtTimestampLt = "completed_at_timestamp_lt"
        case completedAtTimestampLte = "completed_at_timestamp_lte"
        case coordinatorAssignedUserIds = "coordinator_assigned_user_ids"
        case coordinatorDepartmentIds = "coordinator_department_ids"
        case coordinatorLabels = "coordinator_labels"
        case coordinatorOrgId = "coordinator_org_id"
        case coordinatorShipperAccountIds = "coordinator_shipper_account_ids"
        case draftStartedAtTimestampGte = "draft_started_at_timestamp_gte"
        case draftStartedAtTimestampLt = "draft_started_at_timestamp_lt"
        case draftStartedAtTimestampLte = "draft_started_at_timestamp_lte"
        case exceptionAtTimestampGte = "exception_at_timestamp_gte"
        case exceptionAtTimestampLt = "exception_at_timestamp_lt"
        case exceptionAtTimestampLte = "exception_at_timestamp_lte"
        case executorDepartmentIds = "executor_department_ids"
        case executorOrgId = "executor_org_id"
        case executorTaskGroupStatuses = "executor_task_group_statuses"
        case hasInvoice = "has_invoice"
        case inProgressAtTimestampGte = "in_progress_at_timestamp_gte"
        case inProgressAtTimestampLt = "in_progress_at_timestamp_lt"
        case inProgressAtTimestampLte = "in_progress_at_timestamp_lte"
        case lastDeliveryTaskCompletedAtTimestampGte = "last_delivery_task_completed_at_timestamp_gte"
        case lastDeliveryTaskCompletedAtTimestampLt = "last_delivery_task_completed_at_timestamp_lt"
        case lastDeliveryTaskCompletedAtTimestampLte = "last_delivery_task_completed_at_timestamp_lte"
        case offChrtExecutorOrgDataId = "off_chrt_executor_org_data_id"
        case offChrtShipperOrgDataId = "off_chrt_shipper_org_data_id"
        case orderClassificationByTaskGroupType = "order_classification_by_task_group_type"
        case orderIds = "order_ids"
        case providerRole = "provider_role"
        case serviceLines = "service_lines"
        case shipperOrgId = "shipper_org_id"
        case stagedAtTimestampGte = "staged_at_timestamp_gte"
        case stagedAtTimestampLt = "staged_at_timestamp_lt"
        case stagedAtTimestampLte = "staged_at_timestamp_lte"
        case statuses
    }
}