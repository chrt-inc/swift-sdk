import Foundation

public enum OrderFeedbackSeverityEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case error
    case warning
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.error, .warning]

    public init(rawValue: String) {
        switch rawValue {
        case "error": self = .error
        case "warning": self = .warning
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .error: return "error"
        case .warning: return "warning"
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