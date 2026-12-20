import Foundation

public enum ChampAirWaybillStatusEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case draft
    case submitted
    case accepted
    case rejected
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.draft, .submitted, .accepted, .rejected]

    public init(rawValue: String) {
        switch rawValue {
        case "draft": self = .draft
        case "submitted": self = .submitted
        case "accepted": self = .accepted
        case "rejected": self = .rejected
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .draft: return "draft"
        case .submitted: return "submitted"
        case .accepted: return "accepted"
        case .rejected: return "rejected"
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