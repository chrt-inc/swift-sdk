import Foundation

public enum CargoOnFlightAirWaybillMessageResponseProvenanceEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case airline
    case manual
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.airline, .manual]

    public init(rawValue: String) {
        switch rawValue {
        case "airline": self = .airline
        case "manual": self = .manual
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .airline: return "airline"
        case .manual: return "manual"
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