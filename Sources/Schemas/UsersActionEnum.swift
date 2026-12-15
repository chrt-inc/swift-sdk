import Foundation

public enum UsersActionEnum: String, Codable, Hashable, CaseIterable, Sendable {
    case readUserSettings
    case createUserSettings
    case updateUserSettings
    case resetUserSettings
}