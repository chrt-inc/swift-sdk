import Foundation

public enum TableQueryPreflightOutcomeEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case resolved
    case partial
    case unsupportedHandoff
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.resolved, .partial, .unsupportedHandoff]

    public init(rawValue: String) {
        switch rawValue {
        case "resolved": self = .resolved
        case "partial": self = .partial
        case "unsupported_handoff": self = .unsupportedHandoff
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .resolved: return "resolved"
        case .partial: return "partial"
        case .unsupportedHandoff: return "unsupported_handoff"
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