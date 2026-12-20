import Foundation

public enum OrderBillingSurchargeTypeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case equipment
    case dangerousGoods
    case afterHours
    case weekend
    case holiday
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.equipment, .dangerousGoods, .afterHours, .weekend, .holiday]

    public init(rawValue: String) {
        switch rawValue {
        case "equipment": self = .equipment
        case "dangerous_goods": self = .dangerousGoods
        case "after_hours": self = .afterHours
        case "weekend": self = .weekend
        case "holiday": self = .holiday
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .equipment: return "equipment"
        case .dangerousGoods: return "dangerous_goods"
        case .afterHours: return "after_hours"
        case .weekend: return "weekend"
        case .holiday: return "holiday"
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