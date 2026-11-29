import Foundation

public struct NotificationGroupExpandedRes: Codable, Hashable, Sendable {
    /// Cedar actions the caller may take on this notification group, for showing or hiding controls. The route behind each action still checks.
    public let allowedActions: [NotificationGroupExpandedResAllowedActionsItem]
    public let notificationGroup: NotificationGroup1
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        allowedActions: [NotificationGroupExpandedResAllowedActionsItem],
        notificationGroup: NotificationGroup1,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.allowedActions = allowedActions
        self.notificationGroup = notificationGroup
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.allowedActions = try container.decode([NotificationGroupExpandedResAllowedActionsItem].self, forKey: .allowedActions)
        self.notificationGroup = try container.decode(NotificationGroup1.self, forKey: .notificationGroup)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.allowedActions, forKey: .allowedActions)
        try container.encode(self.notificationGroup, forKey: .notificationGroup)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case allowedActions = "allowed_actions"
        case notificationGroup = "notification_group"
    }
}