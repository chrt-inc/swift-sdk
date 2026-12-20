import Foundation

public enum RateSheetSelectionSourceEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case `default`
    case manual
    case template
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.`default`, .manual, .template]

    public init(rawValue: String) {
        switch rawValue {
        case "default": self = .`default`
        case "manual": self = .manual
        case "template": self = .template
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .`default`: return "default"
        case .manual: return "manual"
        case .template: return "template"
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