import Foundation

public enum DepartmentTypeaheadFieldEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case name
    case shortId
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.name, .shortId]

    public init(rawValue: String) {
        switch rawValue {
        case "name": self = .name
        case "short_id": self = .shortId
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .name: return "name"
        case .shortId: return "short_id"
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