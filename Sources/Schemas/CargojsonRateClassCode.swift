import Foundation

/// https://github.com/champ-cargosystems-gmbh/cargojson.champ.aero/blob/master/src/main/java/aero/champ/cargojson/common/RateClassCode.java
public enum CargojsonRateClassCode: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case basicCharge
    case classRateReduction
    case classRateSurcharge
    case internationalPriorityServiceRate
    case minimumCharge
    case normalRate
    case quantityRate
    case ratePerKilogram
    case specificCommodityRate
    case unitLoadDeviceAdditionalInformation
    case unitLoadDeviceAdditionalRate
    case unitLoadDevideBasicChargeOrRate
    case unitLoadDeviceDiscount
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.basicCharge, .classRateReduction, .classRateSurcharge, .internationalPriorityServiceRate, .minimumCharge, .normalRate, .quantityRate, .ratePerKilogram, .specificCommodityRate, .unitLoadDeviceAdditionalInformation, .unitLoadDeviceAdditionalRate, .unitLoadDevideBasicChargeOrRate, .unitLoadDeviceDiscount]

    public init(rawValue: String) {
        switch rawValue {
        case "BASIC_CHARGE": self = .basicCharge
        case "CLASS_RATE_REDUCTION": self = .classRateReduction
        case "CLASS_RATE_SURCHARGE": self = .classRateSurcharge
        case "INTERNATIONAL_PRIORITY_SERVICE_RATE": self = .internationalPriorityServiceRate
        case "MINIMUM_CHARGE": self = .minimumCharge
        case "NORMAL_RATE": self = .normalRate
        case "QUANTITY_RATE": self = .quantityRate
        case "RATE_PER_KILOGRAM": self = .ratePerKilogram
        case "SPECIFIC_COMMODITY_RATE": self = .specificCommodityRate
        case "UNIT_LOAD_DEVICE_ADDITIONAL_INFORMATION": self = .unitLoadDeviceAdditionalInformation
        case "UNIT_LOAD_DEVICE_ADDITIONAL_RATE": self = .unitLoadDeviceAdditionalRate
        case "UNIT_LOAD_DEVIDE_BASIC_CHARGE_OR_RATE": self = .unitLoadDevideBasicChargeOrRate
        case "UNIT_LOAD_DEVICE_DISCOUNT": self = .unitLoadDeviceDiscount
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .basicCharge: return "BASIC_CHARGE"
        case .classRateReduction: return "CLASS_RATE_REDUCTION"
        case .classRateSurcharge: return "CLASS_RATE_SURCHARGE"
        case .internationalPriorityServiceRate: return "INTERNATIONAL_PRIORITY_SERVICE_RATE"
        case .minimumCharge: return "MINIMUM_CHARGE"
        case .normalRate: return "NORMAL_RATE"
        case .quantityRate: return "QUANTITY_RATE"
        case .ratePerKilogram: return "RATE_PER_KILOGRAM"
        case .specificCommodityRate: return "SPECIFIC_COMMODITY_RATE"
        case .unitLoadDeviceAdditionalInformation: return "UNIT_LOAD_DEVICE_ADDITIONAL_INFORMATION"
        case .unitLoadDeviceAdditionalRate: return "UNIT_LOAD_DEVICE_ADDITIONAL_RATE"
        case .unitLoadDevideBasicChargeOrRate: return "UNIT_LOAD_DEVIDE_BASIC_CHARGE_OR_RATE"
        case .unitLoadDeviceDiscount: return "UNIT_LOAD_DEVICE_DISCOUNT"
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