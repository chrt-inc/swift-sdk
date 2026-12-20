import Foundation

/// Model identifiers approved for new runtime requests.
public enum Model: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case gpt6Astra
    case gpt61Sol
    case gpt62Sol
    case gpt6Luna
    case claudeOpus55
    case claudeSonnet5
    case claudeHaiku45
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.gpt6Astra, .gpt61Sol, .gpt62Sol, .gpt6Luna, .claudeOpus55, .claudeSonnet5, .claudeHaiku45]

    public init(rawValue: String) {
        switch rawValue {
        case "gpt-6-astra": self = .gpt6Astra
        case "gpt-6.1-sol": self = .gpt61Sol
        case "gpt-6.2-sol": self = .gpt62Sol
        case "gpt-6-luna": self = .gpt6Luna
        case "claude-opus-5-5": self = .claudeOpus55
        case "claude-sonnet-5": self = .claudeSonnet5
        case "claude-haiku-4-5": self = .claudeHaiku45
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .gpt6Astra: return "gpt-6-astra"
        case .gpt61Sol: return "gpt-6.1-sol"
        case .gpt62Sol: return "gpt-6.2-sol"
        case .gpt6Luna: return "gpt-6-luna"
        case .claudeOpus55: return "claude-opus-5-5"
        case .claudeSonnet5: return "claude-sonnet-5"
        case .claudeHaiku45: return "claude-haiku-4-5"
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