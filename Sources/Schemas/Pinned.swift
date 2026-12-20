import Foundation

public enum Pinned: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case left
    case right
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.left, .right]

    public init(rawValue: String) {
        switch rawValue {
        case "left": self = .left
        case "right": self = .right
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .left: return "left"
        case .right: return "right"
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