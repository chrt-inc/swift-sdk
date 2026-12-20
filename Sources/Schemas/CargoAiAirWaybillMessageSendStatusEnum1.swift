import Foundation

public enum CargoAiAirWaybillMessageSendStatusEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case pending
    case transmitted
    case refused
    case unanswered
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.pending, .transmitted, .refused, .unanswered]

    public init(rawValue: String) {
        switch rawValue {
        case "pending": self = .pending
        case "transmitted": self = .transmitted
        case "refused": self = .refused
        case "unanswered": self = .unanswered
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .pending: return "pending"
        case .transmitted: return "transmitted"
        case .refused: return "refused"
        case .unanswered: return "unanswered"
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