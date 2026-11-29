import Foundation

public struct CedarDenialRes: Codable, Hashable, Sendable {
    /// The Cedar action denied, e.g. `cancelOrder`.
    public let action: String
    /// cedarUnprovisioned: the caller has no authz record in this org. cedarDenied: no policy permits the action.
    public let code: CedarDenialCodeEnum
    /// Matches the `Cedar decision` log line, for support to look up why.
    public let decisionId: String
    public let detail: Forbidden?
    /// The Cedar entity type acted on, e.g. `Shipping::Order`.
    public let resourceType: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String,
        code: CedarDenialCodeEnum,
        decisionId: String,
        detail: Forbidden? = nil,
        resourceType: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.code = code
        self.decisionId = decisionId
        self.detail = detail
        self.resourceType = resourceType
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decode(String.self, forKey: .action)
        self.code = try container.decode(CedarDenialCodeEnum.self, forKey: .code)
        self.decisionId = try container.decode(String.self, forKey: .decisionId)
        self.detail = try container.decodeIfPresent(Forbidden.self, forKey: .detail)
        self.resourceType = try container.decode(String.self, forKey: .resourceType)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.action, forKey: .action)
        try container.encode(self.code, forKey: .code)
        try container.encode(self.decisionId, forKey: .decisionId)
        try container.encodeIfPresent(self.detail, forKey: .detail)
        try container.encode(self.resourceType, forKey: .resourceType)
    }

    public enum Forbidden: String, Codable, Hashable, CaseIterable, Sendable {
        case forbidden = "Forbidden"
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case code
        case decisionId = "decision_id"
        case detail
        case resourceType = "resource_type"
    }
}