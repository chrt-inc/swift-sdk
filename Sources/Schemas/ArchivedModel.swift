import Foundation

/// Append-only model identifiers accepted when reading persisted data.
public enum ArchivedModel: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case gpt55
    case gpt54
    case gpt54Mini
    case claudeOpus47
    case claudeSonnet46
    case claudeHaiku45
    case gpt56Terra
    case gpt56Luna
    case gpt56Sol
    case gpt6Sol
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.gpt55, .gpt54, .gpt54Mini, .claudeOpus47, .claudeSonnet46, .claudeHaiku45, .gpt56Terra, .gpt56Luna, .gpt56Sol, .gpt6Sol]

    public init(rawValue: String) {
        switch rawValue {
        case "gpt-5.5": self = .gpt55
        case "gpt-5.4": self = .gpt54
        case "gpt-5.4-mini": self = .gpt54Mini
        case "claude-opus-4-7": self = .claudeOpus47
        case "claude-sonnet-4-6": self = .claudeSonnet46
        case "claude-haiku-4-5": self = .claudeHaiku45
        case "gpt-5.6-terra": self = .gpt56Terra
        case "gpt-5.6-luna": self = .gpt56Luna
        case "gpt-5.6-sol": self = .gpt56Sol
        case "gpt-6-sol": self = .gpt6Sol
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .gpt55: return "gpt-5.5"
        case .gpt54: return "gpt-5.4"
        case .gpt54Mini: return "gpt-5.4-mini"
        case .claudeOpus47: return "claude-opus-4-7"
        case .claudeSonnet46: return "claude-sonnet-4-6"
        case .claudeHaiku45: return "claude-haiku-4-5"
        case .gpt56Terra: return "gpt-5.6-terra"
        case .gpt56Luna: return "gpt-5.6-luna"
        case .gpt56Sol: return "gpt-5.6-sol"
        case .gpt6Sol: return "gpt-6-sol"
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