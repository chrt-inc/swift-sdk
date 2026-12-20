import Foundation

public enum AudioTranscriptStatusEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case completed
    case failed
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.completed, .failed]

    public init(rawValue: String) {
        switch rawValue {
        case "completed": self = .completed
        case "failed": self = .failed
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .completed: return "completed"
        case .failed: return "failed"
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