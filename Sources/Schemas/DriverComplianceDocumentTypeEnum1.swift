import Foundation

public enum DriverComplianceDocumentTypeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case driversLicense
    case commercialDriversLicense
    case tsaSta
    case iataDangerousGoods
    case dotHazmat
    case cdlHazmatEndorsement
    case oshaBloodbornePathogens
    case medicalSpecimen
    case clinicalLabSpecimen
    case pathology
    case bloodProducts
    case pharmaceutical
    case coldChain
    case vehicleRegistration
    case vehicleInspection
    case backgroundCheck
    case mvrCheck
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.driversLicense, .commercialDriversLicense, .tsaSta, .iataDangerousGoods, .dotHazmat, .cdlHazmatEndorsement, .oshaBloodbornePathogens, .medicalSpecimen, .clinicalLabSpecimen, .pathology, .bloodProducts, .pharmaceutical, .coldChain, .vehicleRegistration, .vehicleInspection, .backgroundCheck, .mvrCheck]

    public init(rawValue: String) {
        switch rawValue {
        case "drivers_license": self = .driversLicense
        case "commercial_drivers_license": self = .commercialDriversLicense
        case "tsa_sta": self = .tsaSta
        case "iata_dangerous_goods": self = .iataDangerousGoods
        case "dot_hazmat": self = .dotHazmat
        case "cdl_hazmat_endorsement": self = .cdlHazmatEndorsement
        case "osha_bloodborne_pathogens": self = .oshaBloodbornePathogens
        case "medical_specimen": self = .medicalSpecimen
        case "clinical_lab_specimen": self = .clinicalLabSpecimen
        case "pathology": self = .pathology
        case "blood_products": self = .bloodProducts
        case "pharmaceutical": self = .pharmaceutical
        case "cold_chain": self = .coldChain
        case "vehicle_registration": self = .vehicleRegistration
        case "vehicle_inspection": self = .vehicleInspection
        case "background_check": self = .backgroundCheck
        case "mvr_check": self = .mvrCheck
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .driversLicense: return "drivers_license"
        case .commercialDriversLicense: return "commercial_drivers_license"
        case .tsaSta: return "tsa_sta"
        case .iataDangerousGoods: return "iata_dangerous_goods"
        case .dotHazmat: return "dot_hazmat"
        case .cdlHazmatEndorsement: return "cdl_hazmat_endorsement"
        case .oshaBloodbornePathogens: return "osha_bloodborne_pathogens"
        case .medicalSpecimen: return "medical_specimen"
        case .clinicalLabSpecimen: return "clinical_lab_specimen"
        case .pathology: return "pathology"
        case .bloodProducts: return "blood_products"
        case .pharmaceutical: return "pharmaceutical"
        case .coldChain: return "cold_chain"
        case .vehicleRegistration: return "vehicle_registration"
        case .vehicleInspection: return "vehicle_inspection"
        case .backgroundCheck: return "background_check"
        case .mvrCheck: return "mvr_check"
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