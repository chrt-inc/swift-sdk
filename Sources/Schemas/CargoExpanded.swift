import Foundation

public struct CargoExpanded: Codable, Hashable, Sendable {
    /// Cedar actions the caller may take on this cargo, for showing or hiding controls. Set by the order and task group detail routes; None elsewhere. The route behind each action still checks.
    public let allowedActions: [CargoExpandedAllowedActionsItem]?
    public let cargo: Cargo1
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        allowedActions: [CargoExpandedAllowedActionsItem]? = nil,
        cargo: Cargo1,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.allowedActions = allowedActions
        self.cargo = cargo
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.allowedActions = try container.decodeIfPresent([CargoExpandedAllowedActionsItem].self, forKey: .allowedActions)
        self.cargo = try container.decode(Cargo1.self, forKey: .cargo)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.allowedActions, forKey: .allowedActions)
        try container.encode(self.cargo, forKey: .cargo)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case allowedActions = "allowed_actions"
        case cargo
    }
}