import Foundation

public enum OrgComplianceDocumentTypeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case securityThreatAssessment
    case insurance
    case indirectAirCarrier
    case customsBroker
    case gdp
    case authorizedEconomicOperator
    case hipaa
    case chainOfCustody
    case autoLiabilityInsurance
    case cargoInsurance
    case generalLiabilityInsurance
    case workersCompInsurance
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.securityThreatAssessment, .insurance, .indirectAirCarrier, .customsBroker, .gdp, .authorizedEconomicOperator, .hipaa, .chainOfCustody, .autoLiabilityInsurance, .cargoInsurance, .generalLiabilityInsurance, .workersCompInsurance]

    public init(rawValue: String) {
        switch rawValue {
        case "security_threat_assessment": self = .securityThreatAssessment
        case "insurance": self = .insurance
        case "indirect_air_carrier": self = .indirectAirCarrier
        case "customs_broker": self = .customsBroker
        case "gdp": self = .gdp
        case "authorized_economic_operator": self = .authorizedEconomicOperator
        case "hipaa": self = .hipaa
        case "chain_of_custody": self = .chainOfCustody
        case "auto_liability_insurance": self = .autoLiabilityInsurance
        case "cargo_insurance": self = .cargoInsurance
        case "general_liability_insurance": self = .generalLiabilityInsurance
        case "workers_comp_insurance": self = .workersCompInsurance
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .securityThreatAssessment: return "security_threat_assessment"
        case .insurance: return "insurance"
        case .indirectAirCarrier: return "indirect_air_carrier"
        case .customsBroker: return "customs_broker"
        case .gdp: return "gdp"
        case .authorizedEconomicOperator: return "authorized_economic_operator"
        case .hipaa: return "hipaa"
        case .chainOfCustody: return "chain_of_custody"
        case .autoLiabilityInsurance: return "auto_liability_insurance"
        case .cargoInsurance: return "cargo_insurance"
        case .generalLiabilityInsurance: return "general_liability_insurance"
        case .workersCompInsurance: return "workers_comp_insurance"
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