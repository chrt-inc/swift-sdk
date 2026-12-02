import Foundation

public struct OrderFeedbackRes: Codable, Hashable, Sendable {
    public let issues: [OrderFeedbackIssue]?
    public let readyToStage: Bool
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        issues: [OrderFeedbackIssue]? = nil,
        readyToStage: Bool,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.issues = issues
        self.readyToStage = readyToStage
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.issues = try container.decodeIfPresent([OrderFeedbackIssue].self, forKey: .issues)
        self.readyToStage = try container.decode(Bool.self, forKey: .readyToStage)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.issues, forKey: .issues)
        try container.encode(self.readyToStage, forKey: .readyToStage)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case issues
        case readyToStage = "ready_to_stage"
    }
}