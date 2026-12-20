import Foundation

public enum DepartmentTypeEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case aerospace
    case agriculture
    case automotive
    case chemicals
    case electronics
    case energy
    case foodAndBeverage
    case general
    case healthcare
    case industrials
    case lifeSciences
    case liveAnimals
    case manufacturing
    case marine
    case pharmaceutical
    case radiopharma
    case retail
    case semiconductor
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.aerospace, .agriculture, .automotive, .chemicals, .electronics, .energy, .foodAndBeverage, .general, .healthcare, .industrials, .lifeSciences, .liveAnimals, .manufacturing, .marine, .pharmaceutical, .radiopharma, .retail, .semiconductor]

    public init(rawValue: String) {
        switch rawValue {
        case "aerospace": self = .aerospace
        case "agriculture": self = .agriculture
        case "automotive": self = .automotive
        case "chemicals": self = .chemicals
        case "electronics": self = .electronics
        case "energy": self = .energy
        case "food_and_beverage": self = .foodAndBeverage
        case "general": self = .general
        case "healthcare": self = .healthcare
        case "industrials": self = .industrials
        case "life_sciences": self = .lifeSciences
        case "live_animals": self = .liveAnimals
        case "manufacturing": self = .manufacturing
        case "marine": self = .marine
        case "pharmaceutical": self = .pharmaceutical
        case "radiopharma": self = .radiopharma
        case "retail": self = .retail
        case "semiconductor": self = .semiconductor
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .aerospace: return "aerospace"
        case .agriculture: return "agriculture"
        case .automotive: return "automotive"
        case .chemicals: return "chemicals"
        case .electronics: return "electronics"
        case .energy: return "energy"
        case .foodAndBeverage: return "food_and_beverage"
        case .general: return "general"
        case .healthcare: return "healthcare"
        case .industrials: return "industrials"
        case .lifeSciences: return "life_sciences"
        case .liveAnimals: return "live_animals"
        case .manufacturing: return "manufacturing"
        case .marine: return "marine"
        case .pharmaceutical: return "pharmaceutical"
        case .radiopharma: return "radiopharma"
        case .retail: return "retail"
        case .semiconductor: return "semiconductor"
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