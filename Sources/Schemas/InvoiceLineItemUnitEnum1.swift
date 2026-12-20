import Foundation

public enum InvoiceLineItemUnitEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case each
    case shipment
    case minute
    case hour
    case day
    case night
    case mile
    case kilometer
    case pound
    case kilogram
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.each, .shipment, .minute, .hour, .day, .night, .mile, .kilometer, .pound, .kilogram]

    public init(rawValue: String) {
        switch rawValue {
        case "each": self = .each
        case "shipment": self = .shipment
        case "minute": self = .minute
        case "hour": self = .hour
        case "day": self = .day
        case "night": self = .night
        case "mile": self = .mile
        case "kilometer": self = .kilometer
        case "pound": self = .pound
        case "kilogram": self = .kilogram
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .each: return "each"
        case .shipment: return "shipment"
        case .minute: return "minute"
        case .hour: return "hour"
        case .day: return "day"
        case .night: return "night"
        case .mile: return "mile"
        case .kilometer: return "kilometer"
        case .pound: return "pound"
        case .kilogram: return "kilogram"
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