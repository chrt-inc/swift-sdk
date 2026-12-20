import Foundation

public enum ChrtManagedRoleEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case driver
    case viewer
    case contributor
    case `operator`
    case operationsManager
    case sales
    case billingContributor
    case billingManager
    case admin
    case superUser
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.driver, .viewer, .contributor, .`operator`, .operationsManager, .sales, .billingContributor, .billingManager, .admin, .superUser]

    public init(rawValue: String) {
        switch rawValue {
        case "driver": self = .driver
        case "viewer": self = .viewer
        case "contributor": self = .contributor
        case "operator": self = .`operator`
        case "operationsManager": self = .operationsManager
        case "sales": self = .sales
        case "billingContributor": self = .billingContributor
        case "billingManager": self = .billingManager
        case "admin": self = .admin
        case "superUser": self = .superUser
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .driver: return "driver"
        case .viewer: return "viewer"
        case .contributor: return "contributor"
        case .`operator`: return "operator"
        case .operationsManager: return "operationsManager"
        case .sales: return "sales"
        case .billingContributor: return "billingContributor"
        case .billingManager: return "billingManager"
        case .admin: return "admin"
        case .superUser: return "superUser"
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