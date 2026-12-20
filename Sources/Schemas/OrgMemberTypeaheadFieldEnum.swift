import Foundation

public enum OrgMemberTypeaheadFieldEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case firstName
    case lastName
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.firstName, .lastName]

    public init(rawValue: String) {
        switch rawValue {
        case "first_name": self = .firstName
        case "last_name": self = .lastName
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .firstName: return "first_name"
        case .lastName: return "last_name"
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