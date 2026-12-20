import Foundation

/// https://github.com/champ-cargosystems-gmbh/cargojson.champ.aero/blob/master/src/main/java/aero/champ/cargojson/common/CASSIndicator.java
public enum CargojsonCassIndicator: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case awbAsInvoice
    case cancelAwb
    case chargesCorrectionAdivce
    case debitOrCreditMemorandum
    case identification
    case lateReportingWaybills
    case noCommissionOrNegativeSalesIncentive
    case originalData
    case revisedAdjustedData
    case serviceAwb
    case taxCalculationRequired
    case voidAwb
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.awbAsInvoice, .cancelAwb, .chargesCorrectionAdivce, .debitOrCreditMemorandum, .identification, .lateReportingWaybills, .noCommissionOrNegativeSalesIncentive, .originalData, .revisedAdjustedData, .serviceAwb, .taxCalculationRequired, .voidAwb]

    public init(rawValue: String) {
        switch rawValue {
        case "AWB_AS_INVOICE": self = .awbAsInvoice
        case "CANCEL_AWB": self = .cancelAwb
        case "CHARGES_CORRECTION_ADIVCE": self = .chargesCorrectionAdivce
        case "DEBIT_OR_CREDIT_MEMORANDUM": self = .debitOrCreditMemorandum
        case "IDENTIFICATION": self = .identification
        case "LATE_REPORTING_WAYBILLS": self = .lateReportingWaybills
        case "NO_COMMISSION_OR_NEGATIVE_SALES_INCENTIVE": self = .noCommissionOrNegativeSalesIncentive
        case "ORIGINAL_DATA": self = .originalData
        case "REVISED_ADJUSTED_DATA": self = .revisedAdjustedData
        case "SERVICE_AWB": self = .serviceAwb
        case "TAX_CALCULATION_REQUIRED": self = .taxCalculationRequired
        case "VOID_AWB": self = .voidAwb
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .awbAsInvoice: return "AWB_AS_INVOICE"
        case .cancelAwb: return "CANCEL_AWB"
        case .chargesCorrectionAdivce: return "CHARGES_CORRECTION_ADIVCE"
        case .debitOrCreditMemorandum: return "DEBIT_OR_CREDIT_MEMORANDUM"
        case .identification: return "IDENTIFICATION"
        case .lateReportingWaybills: return "LATE_REPORTING_WAYBILLS"
        case .noCommissionOrNegativeSalesIncentive: return "NO_COMMISSION_OR_NEGATIVE_SALES_INCENTIVE"
        case .originalData: return "ORIGINAL_DATA"
        case .revisedAdjustedData: return "REVISED_ADJUSTED_DATA"
        case .serviceAwb: return "SERVICE_AWB"
        case .taxCalculationRequired: return "TAX_CALCULATION_REQUIRED"
        case .voidAwb: return "VOID_AWB"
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