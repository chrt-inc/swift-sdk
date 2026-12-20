import Foundation

public enum CedarDenialCodeEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case cedarUnprovisioned
    case cedarDenied
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.cedarUnprovisioned, .cedarDenied]

    public init(rawValue: String) {
        switch rawValue {
        case "cedarUnprovisioned": self = .cedarUnprovisioned
        case "cedarDenied": self = .cedarDenied
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .cedarUnprovisioned: return "cedarUnprovisioned"
        case .cedarDenied: return "cedarDenied"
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