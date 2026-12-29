import Foundation

public struct OrderTaskGroupExecutorDetails1: Codable, Hashable, Sendable {
    /// Mirrors TaskGroup1.driver_id, which remains the source of truth.
    public let driverId: String?
    public let executorAssignedUserIds: [String]?
    public let executorDepartmentIds: [String]?
    public let executorLabels: [String]?
    /// Must be a string starting with `org_`
    public let executorOrgId: String?
    public let offChrtExecutorOrgDataId: String?
    public let status: TaskGroupStatusEnum1
    public let taskGroupId: String
    public let taskGroupShortId: String
    public let taskGroupType: TaskGroupTypeEnum1
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        driverId: String? = nil,
        executorAssignedUserIds: [String]? = nil,
        executorDepartmentIds: [String]? = nil,
        executorLabels: [String]? = nil,
        executorOrgId: String? = nil,
        offChrtExecutorOrgDataId: String? = nil,
        status: TaskGroupStatusEnum1,
        taskGroupId: String,
        taskGroupShortId: String,
        taskGroupType: TaskGroupTypeEnum1,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.driverId = driverId
        self.executorAssignedUserIds = executorAssignedUserIds
        self.executorDepartmentIds = executorDepartmentIds
        self.executorLabels = executorLabels
        self.executorOrgId = executorOrgId
        self.offChrtExecutorOrgDataId = offChrtExecutorOrgDataId
        self.status = status
        self.taskGroupId = taskGroupId
        self.taskGroupShortId = taskGroupShortId
        self.taskGroupType = taskGroupType
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.driverId = try container.decodeIfPresent(String.self, forKey: .driverId)
        self.executorAssignedUserIds = try container.decodeIfPresent([String].self, forKey: .executorAssignedUserIds)
        self.executorDepartmentIds = try container.decodeIfPresent([String].self, forKey: .executorDepartmentIds)
        self.executorLabels = try container.decodeIfPresent([String].self, forKey: .executorLabels)
        self.executorOrgId = try container.decodeIfPresent(String.self, forKey: .executorOrgId)
        self.offChrtExecutorOrgDataId = try container.decodeIfPresent(String.self, forKey: .offChrtExecutorOrgDataId)
        self.status = try container.decode(TaskGroupStatusEnum1.self, forKey: .status)
        self.taskGroupId = try container.decode(String.self, forKey: .taskGroupId)
        self.taskGroupShortId = try container.decode(String.self, forKey: .taskGroupShortId)
        self.taskGroupType = try container.decode(TaskGroupTypeEnum1.self, forKey: .taskGroupType)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.driverId, forKey: .driverId)
        try container.encodeIfPresent(self.executorAssignedUserIds, forKey: .executorAssignedUserIds)
        try container.encodeIfPresent(self.executorDepartmentIds, forKey: .executorDepartmentIds)
        try container.encodeIfPresent(self.executorLabels, forKey: .executorLabels)
        try container.encodeIfPresent(self.executorOrgId, forKey: .executorOrgId)
        try container.encodeIfPresent(self.offChrtExecutorOrgDataId, forKey: .offChrtExecutorOrgDataId)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.taskGroupId, forKey: .taskGroupId)
        try container.encode(self.taskGroupShortId, forKey: .taskGroupShortId)
        try container.encode(self.taskGroupType, forKey: .taskGroupType)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case driverId = "driver_id"
        case executorAssignedUserIds = "executor_assigned_user_ids"
        case executorDepartmentIds = "executor_department_ids"
        case executorLabels = "executor_labels"
        case executorOrgId = "executor_org_id"
        case offChrtExecutorOrgDataId = "off_chrt_executor_org_data_id"
        case status
        case taskGroupId = "task_group_id"
        case taskGroupShortId = "task_group_short_id"
        case taskGroupType = "task_group_type"
    }
}