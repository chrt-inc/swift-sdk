import Foundation

/// Early-warning signal level on shipment execution (alerts.level).
public enum CargoAiTrackAndTraceAlertLevelEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case ok
    case watch
    case atRisk
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.ok, .watch, .atRisk]

    public init(rawValue: String) {
        switch rawValue {
        case "OK": self = .ok
        case "WATCH": self = .watch
        case "AT_RISK": self = .atRisk
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .ok: return "OK"
        case .watch: return "WATCH"
        case .atRisk: return "AT_RISK"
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