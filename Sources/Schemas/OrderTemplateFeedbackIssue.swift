import Foundation

public struct OrderTemplateFeedbackIssue: Codable, Hashable, Sendable {
    public let code: OrderFeedbackCodeEnum
    public let message: String
    public let scope: OrderTemplateFeedbackIssueScope?
    public let severity: OrderFeedbackSeverityEnum
    public let suggestion: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        code: OrderFeedbackCodeEnum,
        message: String,
        scope: OrderTemplateFeedbackIssueScope? = nil,
        severity: OrderFeedbackSeverityEnum,
        suggestion: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.code = code
        self.message = message
        self.scope = scope
        self.severity = severity
        self.suggestion = suggestion
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.code = try container.decode(OrderFeedbackCodeEnum.self, forKey: .code)
        self.message = try container.decode(String.self, forKey: .message)
        self.scope = try container.decodeIfPresent(OrderTemplateFeedbackIssueScope.self, forKey: .scope)
        self.severity = try container.decode(OrderFeedbackSeverityEnum.self, forKey: .severity)
        self.suggestion = try container.decodeIfPresent(String.self, forKey: .suggestion)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.code, forKey: .code)
        try container.encode(self.message, forKey: .message)
        try container.encodeIfPresent(self.scope, forKey: .scope)
        try container.encode(self.severity, forKey: .severity)
        try container.encodeIfPresent(self.suggestion, forKey: .suggestion)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case code
        case message
        case scope
        case severity
        case suggestion
    }
}