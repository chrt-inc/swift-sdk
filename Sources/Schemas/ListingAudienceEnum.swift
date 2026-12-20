import Foundation

public enum ListingAudienceEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case providers
    case drivers
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.providers, .drivers]

    public init(rawValue: String) {
        switch rawValue {
        case "providers": self = .providers
        case "drivers": self = .drivers
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .providers: return "providers"
        case .drivers: return "drivers"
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