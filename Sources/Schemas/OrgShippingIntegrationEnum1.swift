import Foundation

public enum OrgShippingIntegrationEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case xcelerator
    case dispatchScience
    case ontime360
    case cxt
    case atlas
    case ecourier
    case courie
    case alvys
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.xcelerator, .dispatchScience, .ontime360, .cxt, .atlas, .ecourier, .courie, .alvys]

    public init(rawValue: String) {
        switch rawValue {
        case "xcelerator": self = .xcelerator
        case "dispatch_science": self = .dispatchScience
        case "ontime360": self = .ontime360
        case "cxt": self = .cxt
        case "atlas": self = .atlas
        case "ecourier": self = .ecourier
        case "courie": self = .courie
        case "alvys": self = .alvys
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .xcelerator: return "xcelerator"
        case .dispatchScience: return "dispatch_science"
        case .ontime360: return "ontime360"
        case .cxt: return "cxt"
        case .atlas: return "atlas"
        case .ecourier: return "ecourier"
        case .courie: return "courie"
        case .alvys: return "alvys"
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