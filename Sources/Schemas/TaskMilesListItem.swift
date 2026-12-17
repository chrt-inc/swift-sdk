import Foundation

public struct TaskMilesListItem: Codable, Hashable, Sendable {
    public let miles: Double?
    public let taskId: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        miles: Double? = nil,
        taskId: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.miles = miles
        self.taskId = taskId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.miles = try container.decodeIfPresent(Double.self, forKey: .miles)
        self.taskId = try container.decode(String.self, forKey: .taskId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.miles, forKey: .miles)
        try container.encode(self.taskId, forKey: .taskId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case miles
        case taskId = "task_id"
    }
}