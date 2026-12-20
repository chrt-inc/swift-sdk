import Foundation

/// Notification delivery channels.
public enum NotificationChannelsEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case email
    case sms
    case push
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.email, .sms, .push]

    public init(rawValue: String) {
        switch rawValue {
        case "email": self = .email
        case "sms": self = .sms
        case "push": self = .push
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .email: return "email"
        case .sms: return "sms"
        case .push: return "push"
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