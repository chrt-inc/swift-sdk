import Foundation

public enum RateSheetRuleQuantityBasisEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case orderUniqueCargo
    case taskGroupUniqueCargo
    case taskHandledCargo
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.orderUniqueCargo, .taskGroupUniqueCargo, .taskHandledCargo]

    public init(rawValue: String) {
        switch rawValue {
        case "order_unique_cargo": self = .orderUniqueCargo
        case "task_group_unique_cargo": self = .taskGroupUniqueCargo
        case "task_handled_cargo": self = .taskHandledCargo
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .orderUniqueCargo: return "order_unique_cargo"
        case .taskGroupUniqueCargo: return "task_group_unique_cargo"
        case .taskHandledCargo: return "task_handled_cargo"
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