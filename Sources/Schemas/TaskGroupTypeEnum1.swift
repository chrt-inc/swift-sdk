import Foundation

public enum TaskGroupTypeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case chrtGroundProvider
    case cargoOnFlight
    case cargoOnVessel
    case onboardCourier
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.chrtGroundProvider, .cargoOnFlight, .cargoOnVessel, .onboardCourier]

    public init(rawValue: String) {
        switch rawValue {
        case "chrt_ground_provider": self = .chrtGroundProvider
        case "cargo_on_flight": self = .cargoOnFlight
        case "cargo_on_vessel": self = .cargoOnVessel
        case "onboard_courier": self = .onboardCourier
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .chrtGroundProvider: return "chrt_ground_provider"
        case .cargoOnFlight: return "cargo_on_flight"
        case .cargoOnVessel: return "cargo_on_vessel"
        case .onboardCourier: return "onboard_courier"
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