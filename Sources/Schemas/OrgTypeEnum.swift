import Foundation

public enum OrgTypeEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case provider
    case shipper
    case vendor
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.provider, .shipper, .vendor]

    public init(rawValue: String) {
        switch rawValue {
        case "provider": self = .provider
        case "shipper": self = .shipper
        case "vendor": self = .vendor
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .provider: return "provider"
        case .shipper: return "shipper"
        case .vendor: return "vendor"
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