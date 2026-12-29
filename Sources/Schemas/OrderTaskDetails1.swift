import Foundation

/// Server-only copy of one task's filterable fields; see `task_details`.
public struct OrderTaskDetails1: Codable, Hashable, Sendable {
    public let action: ActionModel?
    /// Must be a string starting with `org_`
    public let executorOrgId: String?
    public let locationAddress: String?
    public let locationName: String?
    /// The task's location only when it is a Point, which the radius filter needs; None for no location or any other geometry.
    public let locationPoint: Point?
    public let plannedWindows: [OrderTaskDetailsPlannedWindow1]?
    public let shortId: String
    public let taskGroupId: String
    public let taskId: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: ActionModel? = nil,
        executorOrgId: String? = nil,
        locationAddress: String? = nil,
        locationName: String? = nil,
        locationPoint: Point? = nil,
        plannedWindows: [OrderTaskDetailsPlannedWindow1]? = nil,
        shortId: String,
        taskGroupId: String,
        taskId: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.executorOrgId = executorOrgId
        self.locationAddress = locationAddress
        self.locationName = locationName
        self.locationPoint = locationPoint
        self.plannedWindows = plannedWindows
        self.shortId = shortId
        self.taskGroupId = taskGroupId
        self.taskId = taskId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decodeIfPresent(ActionModel.self, forKey: .action)
        self.executorOrgId = try container.decodeIfPresent(String.self, forKey: .executorOrgId)
        self.locationAddress = try container.decodeIfPresent(String.self, forKey: .locationAddress)
        self.locationName = try container.decodeIfPresent(String.self, forKey: .locationName)
        self.locationPoint = try container.decodeIfPresent(Point.self, forKey: .locationPoint)
        self.plannedWindows = try container.decodeIfPresent([OrderTaskDetailsPlannedWindow1].self, forKey: .plannedWindows)
        self.shortId = try container.decode(String.self, forKey: .shortId)
        self.taskGroupId = try container.decode(String.self, forKey: .taskGroupId)
        self.taskId = try container.decode(String.self, forKey: .taskId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.executorOrgId, forKey: .executorOrgId)
        try container.encodeIfPresent(self.locationAddress, forKey: .locationAddress)
        try container.encodeIfPresent(self.locationName, forKey: .locationName)
        try container.encodeIfPresent(self.locationPoint, forKey: .locationPoint)
        try container.encodeIfPresent(self.plannedWindows, forKey: .plannedWindows)
        try container.encode(self.shortId, forKey: .shortId)
        try container.encode(self.taskGroupId, forKey: .taskGroupId)
        try container.encode(self.taskId, forKey: .taskId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case executorOrgId = "executor_org_id"
        case locationAddress = "location_address"
        case locationName = "location_name"
        case locationPoint = "location_point"
        case plannedWindows = "planned_windows"
        case shortId = "short_id"
        case taskGroupId = "task_group_id"
        case taskId = "task_id"
    }
}