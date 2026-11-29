import Foundation

public struct OperationsTaskListExpandedRes: Codable, Hashable, Sendable {
    /// Cedar actions the caller may take on this operations task list, for showing or hiding controls. The route behind each action still checks.
    public let allowedActions: [OperationsTaskListExpandedResAllowedActionsItem]
    public let operationsTaskList: OperationsTaskList1
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        allowedActions: [OperationsTaskListExpandedResAllowedActionsItem],
        operationsTaskList: OperationsTaskList1,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.allowedActions = allowedActions
        self.operationsTaskList = operationsTaskList
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.allowedActions = try container.decode([OperationsTaskListExpandedResAllowedActionsItem].self, forKey: .allowedActions)
        self.operationsTaskList = try container.decode(OperationsTaskList1.self, forKey: .operationsTaskList)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.allowedActions, forKey: .allowedActions)
        try container.encode(self.operationsTaskList, forKey: .operationsTaskList)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case allowedActions = "allowed_actions"
        case operationsTaskList = "operations_task_list"
    }
}