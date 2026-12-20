import Foundation

public enum CargoOnFlightBookingAircraftBodyTypeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case widebody
    case narrowbody
    case freighter
    case unknown
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.widebody, .narrowbody, .freighter, .unknown]

    public init(rawValue: String) {
        switch rawValue {
        case "widebody": self = .widebody
        case "narrowbody": self = .narrowbody
        case "freighter": self = .freighter
        case "unknown": self = .unknown
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .widebody: return "widebody"
        case .narrowbody: return "narrowbody"
        case .freighter: return "freighter"
        case .unknown: return "unknown"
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