import Foundation

/// https://github.com/champ-cargosystems-gmbh/cargojson.champ.aero/blob/master/src/main/java/aero/champ/cargojson/common/ServiceCode.java
public enum CargojsonServiceCode: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case airportToAirport
    case serviceShipment
    case companyMaterial
    case doorToDoorService
    case airportToDoor
    case flightSpecific
    case doorToAirport
    case companyMail
    case diplomaticMail
    case priorityService
    case undocumentedK
    case undocumentedL
    case undocumentedM
    case undocumentedN
    case undocumentedO
    case smallPackageService
    case undocumentedQ
    case undocumentedR
    case substituteTruck
    case charter
    case undocumentedU
    case undocumentedV
    case undocumentedW
    case expressShipments
    case undocumentedY
    case undocumentedZ
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.airportToAirport, .serviceShipment, .companyMaterial, .doorToDoorService, .airportToDoor, .flightSpecific, .doorToAirport, .companyMail, .diplomaticMail, .priorityService, .undocumentedK, .undocumentedL, .undocumentedM, .undocumentedN, .undocumentedO, .smallPackageService, .undocumentedQ, .undocumentedR, .substituteTruck, .charter, .undocumentedU, .undocumentedV, .undocumentedW, .expressShipments, .undocumentedY, .undocumentedZ]

    public init(rawValue: String) {
        switch rawValue {
        case "AIRPORT_TO_AIRPORT": self = .airportToAirport
        case "SERVICE_SHIPMENT": self = .serviceShipment
        case "COMPANY_MATERIAL": self = .companyMaterial
        case "DOOR_TO_DOOR_SERVICE": self = .doorToDoorService
        case "AIRPORT_TO_DOOR": self = .airportToDoor
        case "FLIGHT_SPECIFIC": self = .flightSpecific
        case "DOOR_TO_AIRPORT": self = .doorToAirport
        case "COMPANY_MAIL": self = .companyMail
        case "DIPLOMATIC_MAIL": self = .diplomaticMail
        case "PRIORITY_SERVICE": self = .priorityService
        case "UNDOCUMENTED_K": self = .undocumentedK
        case "UNDOCUMENTED_L": self = .undocumentedL
        case "UNDOCUMENTED_M": self = .undocumentedM
        case "UNDOCUMENTED_N": self = .undocumentedN
        case "UNDOCUMENTED_O": self = .undocumentedO
        case "SMALL_PACKAGE_SERVICE": self = .smallPackageService
        case "UNDOCUMENTED_Q": self = .undocumentedQ
        case "UNDOCUMENTED_R": self = .undocumentedR
        case "SUBSTITUTE_TRUCK": self = .substituteTruck
        case "CHARTER": self = .charter
        case "UNDOCUMENTED_U": self = .undocumentedU
        case "UNDOCUMENTED_V": self = .undocumentedV
        case "UNDOCUMENTED_W": self = .undocumentedW
        case "EXPRESS_SHIPMENTS": self = .expressShipments
        case "UNDOCUMENTED_Y": self = .undocumentedY
        case "UNDOCUMENTED_Z": self = .undocumentedZ
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .airportToAirport: return "AIRPORT_TO_AIRPORT"
        case .serviceShipment: return "SERVICE_SHIPMENT"
        case .companyMaterial: return "COMPANY_MATERIAL"
        case .doorToDoorService: return "DOOR_TO_DOOR_SERVICE"
        case .airportToDoor: return "AIRPORT_TO_DOOR"
        case .flightSpecific: return "FLIGHT_SPECIFIC"
        case .doorToAirport: return "DOOR_TO_AIRPORT"
        case .companyMail: return "COMPANY_MAIL"
        case .diplomaticMail: return "DIPLOMATIC_MAIL"
        case .priorityService: return "PRIORITY_SERVICE"
        case .undocumentedK: return "UNDOCUMENTED_K"
        case .undocumentedL: return "UNDOCUMENTED_L"
        case .undocumentedM: return "UNDOCUMENTED_M"
        case .undocumentedN: return "UNDOCUMENTED_N"
        case .undocumentedO: return "UNDOCUMENTED_O"
        case .smallPackageService: return "SMALL_PACKAGE_SERVICE"
        case .undocumentedQ: return "UNDOCUMENTED_Q"
        case .undocumentedR: return "UNDOCUMENTED_R"
        case .substituteTruck: return "SUBSTITUTE_TRUCK"
        case .charter: return "CHARTER"
        case .undocumentedU: return "UNDOCUMENTED_U"
        case .undocumentedV: return "UNDOCUMENTED_V"
        case .undocumentedW: return "UNDOCUMENTED_W"
        case .expressShipments: return "EXPRESS_SHIPMENTS"
        case .undocumentedY: return "UNDOCUMENTED_Y"
        case .undocumentedZ: return "UNDOCUMENTED_Z"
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