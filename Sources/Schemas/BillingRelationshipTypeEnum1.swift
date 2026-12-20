import Foundation

public enum BillingRelationshipTypeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case receivable
    case executorPayable
    case driverPayable
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.receivable, .executorPayable, .driverPayable]

    public init(rawValue: String) {
        switch rawValue {
        case "receivable": self = .receivable
        case "executor_payable": self = .executorPayable
        case "driver_payable": self = .driverPayable
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .receivable: return "receivable"
        case .executorPayable: return "executor_payable"
        case .driverPayable: return "driver_payable"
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