import Foundation

public enum InternalDelegationOriginEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case temporalWorker
    case livekitVoiceAgent
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.temporalWorker, .livekitVoiceAgent]

    public init(rawValue: String) {
        switch rawValue {
        case "temporal_worker": self = .temporalWorker
        case "livekit_voice_agent": self = .livekitVoiceAgent
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .temporalWorker: return "temporal_worker"
        case .livekitVoiceAgent: return "livekit_voice_agent"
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