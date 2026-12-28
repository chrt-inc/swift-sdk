import Foundation

public struct Order1: Codable, Hashable, Sendable {
    public let id: String
    public let awbNumbers: [String]?
    public let cancelledAtTimestamp: Date?
    public let completedAtTimestamp: Date?
    public let coordinatorAssignedUserIds: [String]?
    public let coordinatorDepartmentIds: [String]?
    public let coordinatorLabels: [String]?
    /// Must be a string starting with `org_`
    public let coordinatorOrgId: String?
    public let coordinatorShipperAccountId: String?
    public let coordinatorTaskListsToApplyAtOrderStaging: [TaskListToApplyToOrder1]?
    /// Must be a string starting with `org_`
    public let createdByOrgId: String
    /// Must be a string starting with `user_`
    public let createdByUserId: String
    /// Client-supplied key for idempotent draft creation
    public let creationIdempotencyKey: String?
    public let draftStartedAtTimestamp: Date
    public let exceptionAtTimestamp: Date?
    public let inProgressAtTimestamp: Date?
    public let invoiceIds: [String]?
    public let lastDeliveryTaskCompletedAtTimestamp: Date?
    /// Must be a URL-safe string of 1-64 characters. Allowed characters: A-Z, a-z, 0-9, '.', '_', '~', '-' (RFC 3986 unreserved).
    public let offChrtReferenceId: String?
    public let offChrtShipperOrgDataId: String?
    public let offChrtShipperOrgDataIdFacetStr: String?
    public let orderClassificationByTaskGroupType: TaskGroupTypeEnum1?
    public let orderScheduleId: String?
    public let orderScheduleRunIdempotencyKey: String?
    public let orderTemplateNewId: String?
    public let schemaVersion: Int
    public let serviceLine: ServiceLineEnum?
    /// Must be a string starting with `org_`
    public let shipperOrgId: String?
    public let shortId: String
    public let stagedAtTimestamp: Date?
    public let status: OrderStatusEnum1?
    public let taskDetails: [OrderTaskDetails1]?
    public let taskGroupDetails: [OrderTaskGroupExecutorDetails1]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        awbNumbers: [String]? = nil,
        cancelledAtTimestamp: Date? = nil,
        completedAtTimestamp: Date? = nil,
        coordinatorAssignedUserIds: [String]? = nil,
        coordinatorDepartmentIds: [String]? = nil,
        coordinatorLabels: [String]? = nil,
        coordinatorOrgId: String? = nil,
        coordinatorShipperAccountId: String? = nil,
        coordinatorTaskListsToApplyAtOrderStaging: [TaskListToApplyToOrder1]? = nil,
        createdByOrgId: String,
        createdByUserId: String,
        creationIdempotencyKey: String? = nil,
        draftStartedAtTimestamp: Date,
        exceptionAtTimestamp: Date? = nil,
        inProgressAtTimestamp: Date? = nil,
        invoiceIds: [String]? = nil,
        lastDeliveryTaskCompletedAtTimestamp: Date? = nil,
        offChrtReferenceId: String? = nil,
        offChrtShipperOrgDataId: String? = nil,
        offChrtShipperOrgDataIdFacetStr: String? = nil,
        orderClassificationByTaskGroupType: TaskGroupTypeEnum1? = nil,
        orderScheduleId: String? = nil,
        orderScheduleRunIdempotencyKey: String? = nil,
        orderTemplateNewId: String? = nil,
        schemaVersion: Int,
        serviceLine: ServiceLineEnum? = nil,
        shipperOrgId: String? = nil,
        shortId: String,
        stagedAtTimestamp: Date? = nil,
        status: OrderStatusEnum1? = nil,
        taskDetails: [OrderTaskDetails1]? = nil,
        taskGroupDetails: [OrderTaskGroupExecutorDetails1]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.awbNumbers = awbNumbers
        self.cancelledAtTimestamp = cancelledAtTimestamp
        self.completedAtTimestamp = completedAtTimestamp
        self.coordinatorAssignedUserIds = coordinatorAssignedUserIds
        self.coordinatorDepartmentIds = coordinatorDepartmentIds
        self.coordinatorLabels = coordinatorLabels
        self.coordinatorOrgId = coordinatorOrgId
        self.coordinatorShipperAccountId = coordinatorShipperAccountId
        self.coordinatorTaskListsToApplyAtOrderStaging = coordinatorTaskListsToApplyAtOrderStaging
        self.createdByOrgId = createdByOrgId
        self.createdByUserId = createdByUserId
        self.creationIdempotencyKey = creationIdempotencyKey
        self.draftStartedAtTimestamp = draftStartedAtTimestamp
        self.exceptionAtTimestamp = exceptionAtTimestamp
        self.inProgressAtTimestamp = inProgressAtTimestamp
        self.invoiceIds = invoiceIds
        self.lastDeliveryTaskCompletedAtTimestamp = lastDeliveryTaskCompletedAtTimestamp
        self.offChrtReferenceId = offChrtReferenceId
        self.offChrtShipperOrgDataId = offChrtShipperOrgDataId
        self.offChrtShipperOrgDataIdFacetStr = offChrtShipperOrgDataIdFacetStr
        self.orderClassificationByTaskGroupType = orderClassificationByTaskGroupType
        self.orderScheduleId = orderScheduleId
        self.orderScheduleRunIdempotencyKey = orderScheduleRunIdempotencyKey
        self.orderTemplateNewId = orderTemplateNewId
        self.schemaVersion = schemaVersion
        self.serviceLine = serviceLine
        self.shipperOrgId = shipperOrgId
        self.shortId = shortId
        self.stagedAtTimestamp = stagedAtTimestamp
        self.status = status
        self.taskDetails = taskDetails
        self.taskGroupDetails = taskGroupDetails
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.awbNumbers = try container.decodeIfPresent([String].self, forKey: .awbNumbers)
        self.cancelledAtTimestamp = try container.decodeIfPresent(Date.self, forKey: .cancelledAtTimestamp)
        self.completedAtTimestamp = try container.decodeIfPresent(Date.self, forKey: .completedAtTimestamp)
        self.coordinatorAssignedUserIds = try container.decodeIfPresent([String].self, forKey: .coordinatorAssignedUserIds)
        self.coordinatorDepartmentIds = try container.decodeIfPresent([String].self, forKey: .coordinatorDepartmentIds)
        self.coordinatorLabels = try container.decodeIfPresent([String].self, forKey: .coordinatorLabels)
        self.coordinatorOrgId = try container.decodeIfPresent(String.self, forKey: .coordinatorOrgId)
        self.coordinatorShipperAccountId = try container.decodeIfPresent(String.self, forKey: .coordinatorShipperAccountId)
        self.coordinatorTaskListsToApplyAtOrderStaging = try container.decodeIfPresent([TaskListToApplyToOrder1].self, forKey: .coordinatorTaskListsToApplyAtOrderStaging)
        self.createdByOrgId = try container.decode(String.self, forKey: .createdByOrgId)
        self.createdByUserId = try container.decode(String.self, forKey: .createdByUserId)
        self.creationIdempotencyKey = try container.decodeIfPresent(String.self, forKey: .creationIdempotencyKey)
        self.draftStartedAtTimestamp = try container.decode(Date.self, forKey: .draftStartedAtTimestamp)
        self.exceptionAtTimestamp = try container.decodeIfPresent(Date.self, forKey: .exceptionAtTimestamp)
        self.inProgressAtTimestamp = try container.decodeIfPresent(Date.self, forKey: .inProgressAtTimestamp)
        self.invoiceIds = try container.decodeIfPresent([String].self, forKey: .invoiceIds)
        self.lastDeliveryTaskCompletedAtTimestamp = try container.decodeIfPresent(Date.self, forKey: .lastDeliveryTaskCompletedAtTimestamp)
        self.offChrtReferenceId = try container.decodeIfPresent(String.self, forKey: .offChrtReferenceId)
        self.offChrtShipperOrgDataId = try container.decodeIfPresent(String.self, forKey: .offChrtShipperOrgDataId)
        self.offChrtShipperOrgDataIdFacetStr = try container.decodeIfPresent(String.self, forKey: .offChrtShipperOrgDataIdFacetStr)
        self.orderClassificationByTaskGroupType = try container.decodeIfPresent(TaskGroupTypeEnum1.self, forKey: .orderClassificationByTaskGroupType)
        self.orderScheduleId = try container.decodeIfPresent(String.self, forKey: .orderScheduleId)
        self.orderScheduleRunIdempotencyKey = try container.decodeIfPresent(String.self, forKey: .orderScheduleRunIdempotencyKey)
        self.orderTemplateNewId = try container.decodeIfPresent(String.self, forKey: .orderTemplateNewId)
        self.schemaVersion = try container.decode(Int.self, forKey: .schemaVersion)
        self.serviceLine = try container.decodeIfPresent(ServiceLineEnum.self, forKey: .serviceLine)
        self.shipperOrgId = try container.decodeIfPresent(String.self, forKey: .shipperOrgId)
        self.shortId = try container.decode(String.self, forKey: .shortId)
        self.stagedAtTimestamp = try container.decodeIfPresent(Date.self, forKey: .stagedAtTimestamp)
        self.status = try container.decodeIfPresent(OrderStatusEnum1.self, forKey: .status)
        self.taskDetails = try container.decodeIfPresent([OrderTaskDetails1].self, forKey: .taskDetails)
        self.taskGroupDetails = try container.decodeIfPresent([OrderTaskGroupExecutorDetails1].self, forKey: .taskGroupDetails)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encodeIfPresent(self.awbNumbers, forKey: .awbNumbers)
        try container.encodeIfPresent(self.cancelledAtTimestamp, forKey: .cancelledAtTimestamp)
        try container.encodeIfPresent(self.completedAtTimestamp, forKey: .completedAtTimestamp)
        try container.encodeIfPresent(self.coordinatorAssignedUserIds, forKey: .coordinatorAssignedUserIds)
        try container.encodeIfPresent(self.coordinatorDepartmentIds, forKey: .coordinatorDepartmentIds)
        try container.encodeIfPresent(self.coordinatorLabels, forKey: .coordinatorLabels)
        try container.encodeIfPresent(self.coordinatorOrgId, forKey: .coordinatorOrgId)
        try container.encodeIfPresent(self.coordinatorShipperAccountId, forKey: .coordinatorShipperAccountId)
        try container.encodeIfPresent(self.coordinatorTaskListsToApplyAtOrderStaging, forKey: .coordinatorTaskListsToApplyAtOrderStaging)
        try container.encode(self.createdByOrgId, forKey: .createdByOrgId)
        try container.encode(self.createdByUserId, forKey: .createdByUserId)
        try container.encodeIfPresent(self.creationIdempotencyKey, forKey: .creationIdempotencyKey)
        try container.encode(self.draftStartedAtTimestamp, forKey: .draftStartedAtTimestamp)
        try container.encodeIfPresent(self.exceptionAtTimestamp, forKey: .exceptionAtTimestamp)
        try container.encodeIfPresent(self.inProgressAtTimestamp, forKey: .inProgressAtTimestamp)
        try container.encodeIfPresent(self.invoiceIds, forKey: .invoiceIds)
        try container.encodeIfPresent(self.lastDeliveryTaskCompletedAtTimestamp, forKey: .lastDeliveryTaskCompletedAtTimestamp)
        try container.encodeIfPresent(self.offChrtReferenceId, forKey: .offChrtReferenceId)
        try container.encodeIfPresent(self.offChrtShipperOrgDataId, forKey: .offChrtShipperOrgDataId)
        try container.encodeIfPresent(self.offChrtShipperOrgDataIdFacetStr, forKey: .offChrtShipperOrgDataIdFacetStr)
        try container.encodeIfPresent(self.orderClassificationByTaskGroupType, forKey: .orderClassificationByTaskGroupType)
        try container.encodeIfPresent(self.orderScheduleId, forKey: .orderScheduleId)
        try container.encodeIfPresent(self.orderScheduleRunIdempotencyKey, forKey: .orderScheduleRunIdempotencyKey)
        try container.encodeIfPresent(self.orderTemplateNewId, forKey: .orderTemplateNewId)
        try container.encode(self.schemaVersion, forKey: .schemaVersion)
        try container.encodeIfPresent(self.serviceLine, forKey: .serviceLine)
        try container.encodeIfPresent(self.shipperOrgId, forKey: .shipperOrgId)
        try container.encode(self.shortId, forKey: .shortId)
        try container.encodeIfPresent(self.stagedAtTimestamp, forKey: .stagedAtTimestamp)
        try container.encodeIfPresent(self.status, forKey: .status)
        try container.encodeIfPresent(self.taskDetails, forKey: .taskDetails)
        try container.encodeIfPresent(self.taskGroupDetails, forKey: .taskGroupDetails)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id = "_id"
        case awbNumbers = "awb_numbers"
        case cancelledAtTimestamp = "cancelled_at_timestamp"
        case completedAtTimestamp = "completed_at_timestamp"
        case coordinatorAssignedUserIds = "coordinator_assigned_user_ids"
        case coordinatorDepartmentIds = "coordinator_department_ids"
        case coordinatorLabels = "coordinator_labels"
        case coordinatorOrgId = "coordinator_org_id"
        case coordinatorShipperAccountId = "coordinator_shipper_account_id"
        case coordinatorTaskListsToApplyAtOrderStaging = "coordinator_task_lists_to_apply_at_order_staging"
        case createdByOrgId = "created_by_org_id"
        case createdByUserId = "created_by_user_id"
        case creationIdempotencyKey = "creation_idempotency_key"
        case draftStartedAtTimestamp = "draft_started_at_timestamp"
        case exceptionAtTimestamp = "exception_at_timestamp"
        case inProgressAtTimestamp = "in_progress_at_timestamp"
        case invoiceIds = "invoice_ids"
        case lastDeliveryTaskCompletedAtTimestamp = "last_delivery_task_completed_at_timestamp"
        case offChrtReferenceId = "off_chrt_reference_id"
        case offChrtShipperOrgDataId = "off_chrt_shipper_org_data_id"
        case offChrtShipperOrgDataIdFacetStr = "off_chrt_shipper_org_data_id__facet_str"
        case orderClassificationByTaskGroupType = "order_classification_by_task_group_type"
        case orderScheduleId = "order_schedule_id"
        case orderScheduleRunIdempotencyKey = "order_schedule_run_idempotency_key"
        case orderTemplateNewId = "order_template_new_id"
        case schemaVersion = "schema_version"
        case serviceLine = "service_line"
        case shipperOrgId = "shipper_org_id"
        case shortId = "short_id"
        case stagedAtTimestamp = "staged_at_timestamp"
        case status
        case taskDetails = "task_details"
        case taskGroupDetails = "task_group_details"
    }
}