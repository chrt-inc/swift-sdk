import Foundation

public struct OrderTemplateFeedbackIssueScope: Codable, Hashable, Sendable {
    public let cargoKey: String?
    public let taskArtifactKey: String?
    public let taskGroupKey: String?
    public let taskKey: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        cargoKey: String? = nil,
        taskArtifactKey: String? = nil,
        taskGroupKey: String? = nil,
        taskKey: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.cargoKey = cargoKey
        self.taskArtifactKey = taskArtifactKey
        self.taskGroupKey = taskGroupKey
        self.taskKey = taskKey
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.cargoKey = try container.decodeIfPresent(String.self, forKey: .cargoKey)
        self.taskArtifactKey = try container.decodeIfPresent(String.self, forKey: .taskArtifactKey)
        self.taskGroupKey = try container.decodeIfPresent(String.self, forKey: .taskGroupKey)
        self.taskKey = try container.decodeIfPresent(String.self, forKey: .taskKey)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.cargoKey, forKey: .cargoKey)
        try container.encodeIfPresent(self.taskArtifactKey, forKey: .taskArtifactKey)
        try container.encodeIfPresent(self.taskGroupKey, forKey: .taskGroupKey)
        try container.encodeIfPresent(self.taskKey, forKey: .taskKey)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case cargoKey = "cargo_key"
        case taskArtifactKey = "task_artifact_key"
        case taskGroupKey = "task_group_key"
        case taskKey = "task_key"
    }
}