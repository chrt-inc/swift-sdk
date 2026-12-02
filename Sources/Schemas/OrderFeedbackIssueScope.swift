import Foundation

public struct OrderFeedbackIssueScope: Codable, Hashable, Sendable {
    public let cargoId: String?
    public let taskArtifactId: String?
    public let taskGroupId: String?
    public let taskId: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        cargoId: String? = nil,
        taskArtifactId: String? = nil,
        taskGroupId: String? = nil,
        taskId: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.cargoId = cargoId
        self.taskArtifactId = taskArtifactId
        self.taskGroupId = taskGroupId
        self.taskId = taskId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.cargoId = try container.decodeIfPresent(String.self, forKey: .cargoId)
        self.taskArtifactId = try container.decodeIfPresent(String.self, forKey: .taskArtifactId)
        self.taskGroupId = try container.decodeIfPresent(String.self, forKey: .taskGroupId)
        self.taskId = try container.decodeIfPresent(String.self, forKey: .taskId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.cargoId, forKey: .cargoId)
        try container.encodeIfPresent(self.taskArtifactId, forKey: .taskArtifactId)
        try container.encodeIfPresent(self.taskGroupId, forKey: .taskGroupId)
        try container.encodeIfPresent(self.taskId, forKey: .taskId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case cargoId = "cargo_id"
        case taskArtifactId = "task_artifact_id"
        case taskGroupId = "task_group_id"
        case taskId = "task_id"
    }
}