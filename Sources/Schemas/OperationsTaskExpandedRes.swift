import Foundation

public struct OperationsTaskExpandedRes: Codable, Hashable, Sendable {
    /// Cedar actions the caller may take on this operations task, for showing or hiding controls. The route behind each action still checks.
    public let allowedActions: [OperationsTaskExpandedResAllowedActionsItem]
    public let operationsTask: OperationsTask1
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        allowedActions: [OperationsTaskExpandedResAllowedActionsItem],
        operationsTask: OperationsTask1,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.allowedActions = allowedActions
        self.operationsTask = operationsTask
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.allowedActions = try container.decode([OperationsTaskExpandedResAllowedActionsItem].self, forKey: .allowedActions)
        self.operationsTask = try container.decode(OperationsTask1.self, forKey: .operationsTask)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.allowedActions, forKey: .allowedActions)
        try container.encode(self.operationsTask, forKey: .operationsTask)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case allowedActions = "allowed_actions"
        case operationsTask = "operations_task"
    }
}