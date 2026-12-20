import Foundation

public enum DepartmentSortByEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case createdAt
    case departmentType
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.createdAt, .departmentType]

    public init(rawValue: String) {
        switch rawValue {
        case "created_at": self = .createdAt
        case "department_type": self = .departmentType
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .createdAt: return "created_at"
        case .departmentType: return "department_type"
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