import Foundation

public enum TimeGranularity: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case hour
    case day
    case week
    case month
    case year
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.hour, .day, .week, .month, .year]

    public init(rawValue: String) {
        switch rawValue {
        case "hour": self = .hour
        case "day": self = .day
        case "week": self = .week
        case "month": self = .month
        case "year": self = .year
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .hour: return "hour"
        case .day: return "day"
        case .week: return "week"
        case .month: return "month"
        case .year: return "year"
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