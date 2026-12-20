import Foundation

public enum VehicleTypeEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case sedan
    case suv
    case cargoVan
    case boxTruck
    case flatbed
    case semiTruck
    case airplane
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.sedan, .suv, .cargoVan, .boxTruck, .flatbed, .semiTruck, .airplane]

    public init(rawValue: String) {
        switch rawValue {
        case "sedan": self = .sedan
        case "suv": self = .suv
        case "cargo_van": self = .cargoVan
        case "box_truck": self = .boxTruck
        case "flatbed": self = .flatbed
        case "semi_truck": self = .semiTruck
        case "airplane": self = .airplane
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .sedan: return "sedan"
        case .suv: return "suv"
        case .cargoVan: return "cargo_van"
        case .boxTruck: return "box_truck"
        case .flatbed: return "flatbed"
        case .semiTruck: return "semi_truck"
        case .airplane: return "airplane"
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