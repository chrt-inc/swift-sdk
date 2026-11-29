import Foundation

public enum NotificationsActionEnum: String, Codable, Hashable, CaseIterable, Sendable {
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
}