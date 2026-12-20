import Foundation

public enum NotificationsActionEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case listNotificationGroups
    case createNotificationGroup
    case listMemberNotificationGroups
    case createWebhookApp
    case accessWebhookAppPortal
    case enableWebhooks
    case disableWebhooks
    case readNotificationGroupAsAdministrator
    case updateNotificationGroupName
    case addNotificationGroupEvent
    case removeNotificationGroupEvent
    case addNotificationGroupUser
    case removeNotificationGroupUser
    case deleteNotificationGroup
    case readNotificationGroupAsMember
    case optInToNotificationGroup
    case optOutOfNotificationGroup
    case listOrderAdHocNotifications
    case createOrderAdHocNotification
    case deleteOrderAdHocNotification
    case listSessionAdHocNotifications
    case createSessionAdHocNotification
    case deleteSessionAdHocNotification
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.listNotificationGroups, .createNotificationGroup, .listMemberNotificationGroups, .createWebhookApp, .accessWebhookAppPortal, .enableWebhooks, .disableWebhooks, .readNotificationGroupAsAdministrator, .updateNotificationGroupName, .addNotificationGroupEvent, .removeNotificationGroupEvent, .addNotificationGroupUser, .removeNotificationGroupUser, .deleteNotificationGroup, .readNotificationGroupAsMember, .optInToNotificationGroup, .optOutOfNotificationGroup, .listOrderAdHocNotifications, .createOrderAdHocNotification, .deleteOrderAdHocNotification, .listSessionAdHocNotifications, .createSessionAdHocNotification, .deleteSessionAdHocNotification]

    public init(rawValue: String) {
        switch rawValue {
        case "listNotificationGroups": self = .listNotificationGroups
        case "createNotificationGroup": self = .createNotificationGroup
        case "listMemberNotificationGroups": self = .listMemberNotificationGroups
        case "createWebhookApp": self = .createWebhookApp
        case "accessWebhookAppPortal": self = .accessWebhookAppPortal
        case "enableWebhooks": self = .enableWebhooks
        case "disableWebhooks": self = .disableWebhooks
        case "readNotificationGroupAsAdministrator": self = .readNotificationGroupAsAdministrator
        case "updateNotificationGroupName": self = .updateNotificationGroupName
        case "addNotificationGroupEvent": self = .addNotificationGroupEvent
        case "removeNotificationGroupEvent": self = .removeNotificationGroupEvent
        case "addNotificationGroupUser": self = .addNotificationGroupUser
        case "removeNotificationGroupUser": self = .removeNotificationGroupUser
        case "deleteNotificationGroup": self = .deleteNotificationGroup
        case "readNotificationGroupAsMember": self = .readNotificationGroupAsMember
        case "optInToNotificationGroup": self = .optInToNotificationGroup
        case "optOutOfNotificationGroup": self = .optOutOfNotificationGroup
        case "listOrderAdHocNotifications": self = .listOrderAdHocNotifications
        case "createOrderAdHocNotification": self = .createOrderAdHocNotification
        case "deleteOrderAdHocNotification": self = .deleteOrderAdHocNotification
        case "listSessionAdHocNotifications": self = .listSessionAdHocNotifications
        case "createSessionAdHocNotification": self = .createSessionAdHocNotification
        case "deleteSessionAdHocNotification": self = .deleteSessionAdHocNotification
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .listNotificationGroups: return "listNotificationGroups"
        case .createNotificationGroup: return "createNotificationGroup"
        case .listMemberNotificationGroups: return "listMemberNotificationGroups"
        case .createWebhookApp: return "createWebhookApp"
        case .accessWebhookAppPortal: return "accessWebhookAppPortal"
        case .enableWebhooks: return "enableWebhooks"
        case .disableWebhooks: return "disableWebhooks"
        case .readNotificationGroupAsAdministrator: return "readNotificationGroupAsAdministrator"
        case .updateNotificationGroupName: return "updateNotificationGroupName"
        case .addNotificationGroupEvent: return "addNotificationGroupEvent"
        case .removeNotificationGroupEvent: return "removeNotificationGroupEvent"
        case .addNotificationGroupUser: return "addNotificationGroupUser"
        case .removeNotificationGroupUser: return "removeNotificationGroupUser"
        case .deleteNotificationGroup: return "deleteNotificationGroup"
        case .readNotificationGroupAsMember: return "readNotificationGroupAsMember"
        case .optInToNotificationGroup: return "optInToNotificationGroup"
        case .optOutOfNotificationGroup: return "optOutOfNotificationGroup"
        case .listOrderAdHocNotifications: return "listOrderAdHocNotifications"
        case .createOrderAdHocNotification: return "createOrderAdHocNotification"
        case .deleteOrderAdHocNotification: return "deleteOrderAdHocNotification"
        case .listSessionAdHocNotifications: return "listSessionAdHocNotifications"
        case .createSessionAdHocNotification: return "createSessionAdHocNotification"
        case .deleteSessionAdHocNotification: return "deleteSessionAdHocNotification"
        case .__unknown(let rawValue): return rawValue
        }
    }

    public init(from decoder: Decoder) throws {
        self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}