import Foundation

public enum CourieStopTypeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case pickUp
    case dropOff
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.pickUp, .dropOff]

    public init(rawValue: String) {
        switch rawValue {
        case "PICK_UP": self = .pickUp
        case "DROP_OFF": self = .dropOff
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .pickUp: return "PICK_UP"
        case .dropOff: return "DROP_OFF"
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