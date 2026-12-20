import Foundation

public enum CargoAiFwbAndFhlChargesDeclaration1WeightOrValuation: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case p
    case c
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.p, .c]

    public init(rawValue: String) {
        switch rawValue {
        case "P": self = .p
        case "C": self = .c
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .p: return "P"
        case .c: return "C"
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