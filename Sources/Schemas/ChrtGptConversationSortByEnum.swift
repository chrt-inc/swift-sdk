import Foundation

public enum ChrtGptConversationSortByEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case updatedAt
    case createdAt
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.updatedAt, .createdAt]

    public init(rawValue: String) {
        switch rawValue {
        case "updated_at": self = .updatedAt
        case "created_at": self = .createdAt
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .updatedAt: return "updated_at"
        case .createdAt: return "created_at"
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