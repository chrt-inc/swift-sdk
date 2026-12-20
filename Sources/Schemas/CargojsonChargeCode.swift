import Foundation

/// https://github.com/champ-cargosystems-gmbh/cargojson.champ.aero/blob/master/src/main/java/aero/champ/cargojson/common/ChargeCode.java
public enum CargojsonChargeCode: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case allChargesCollect
    case allChargesCollectByCreditCard
    case allChargesCollectByGbl
    case allChargesPrepaidCash
    case allChargesPrepaidCredit
    case allChargesPrepaidByCreditCard
    case allChargesPrepaidByGbl
    case destinationCollectCash
    case destinationCollectCredit
    case destinationCollectByMco
    case noCharge
    case noWeightChargeOtherChargesCollect
    case noWeightChargeOtherChargesPrepaidByCreditCard
    case noWeightChargeOtherChargesPrepaidByGbl
    case noWeightChargeOtherChargesPrepaidCash
    case noWeightChargeOtherChargesPrepaidCredit
    case partialCollectCreditPartialPrepaidCash
    case partialCollectCreditPartialPrepaidCredit
    case partialCollectCreditCardPartialPrepaidCash
    case partialCollectCreditCardPartialPrepaidCredit
    case partialPrepaidCashPartialCollectCash
    case partialPrepaidCreditPartialCollectCash
    case partialPrepaidCreditCardPartialCollectCash
    case partialPrepaidCreditCardPartialCollectCredit
    case partialPrepaidCreditCardPartialCollectCreditCard
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.allChargesCollect, .allChargesCollectByCreditCard, .allChargesCollectByGbl, .allChargesPrepaidCash, .allChargesPrepaidCredit, .allChargesPrepaidByCreditCard, .allChargesPrepaidByGbl, .destinationCollectCash, .destinationCollectCredit, .destinationCollectByMco, .noCharge, .noWeightChargeOtherChargesCollect, .noWeightChargeOtherChargesPrepaidByCreditCard, .noWeightChargeOtherChargesPrepaidByGbl, .noWeightChargeOtherChargesPrepaidCash, .noWeightChargeOtherChargesPrepaidCredit, .partialCollectCreditPartialPrepaidCash, .partialCollectCreditPartialPrepaidCredit, .partialCollectCreditCardPartialPrepaidCash, .partialCollectCreditCardPartialPrepaidCredit, .partialPrepaidCashPartialCollectCash, .partialPrepaidCreditPartialCollectCash, .partialPrepaidCreditCardPartialCollectCash, .partialPrepaidCreditCardPartialCollectCredit, .partialPrepaidCreditCardPartialCollectCreditCard]

    public init(rawValue: String) {
        switch rawValue {
        case "ALL_CHARGES_COLLECT": self = .allChargesCollect
        case "ALL_CHARGES_COLLECT_BY_CREDIT_CARD": self = .allChargesCollectByCreditCard
        case "ALL_CHARGES_COLLECT_BY_GBL": self = .allChargesCollectByGbl
        case "ALL_CHARGES_PREPAID_CASH": self = .allChargesPrepaidCash
        case "ALL_CHARGES_PREPAID_CREDIT": self = .allChargesPrepaidCredit
        case "ALL_CHARGES_PREPAID_BY_CREDIT_CARD": self = .allChargesPrepaidByCreditCard
        case "ALL_CHARGES_PREPAID_BY_GBL": self = .allChargesPrepaidByGbl
        case "DESTINATION_COLLECT_CASH": self = .destinationCollectCash
        case "DESTINATION_COLLECT_CREDIT": self = .destinationCollectCredit
        case "DESTINATION_COLLECT_BY_MCO": self = .destinationCollectByMco
        case "NO_CHARGE": self = .noCharge
        case "NO_WEIGHT_CHARGE_OTHER_CHARGES_COLLECT": self = .noWeightChargeOtherChargesCollect
        case "NO_WEIGHT_CHARGE_OTHER_CHARGES_PREPAID_BY_CREDIT_CARD": self = .noWeightChargeOtherChargesPrepaidByCreditCard
        case "NO_WEIGHT_CHARGE_OTHER_CHARGES_PREPAID_BY_GBL": self = .noWeightChargeOtherChargesPrepaidByGbl
        case "NO_WEIGHT_CHARGE_OTHER_CHARGES_PREPAID_CASH": self = .noWeightChargeOtherChargesPrepaidCash
        case "NO_WEIGHT_CHARGE_OTHER_CHARGES_PREPAID_CREDIT": self = .noWeightChargeOtherChargesPrepaidCredit
        case "PARTIAL_COLLECT_CREDIT_PARTIAL_PREPAID_CASH": self = .partialCollectCreditPartialPrepaidCash
        case "PARTIAL_COLLECT_CREDIT_PARTIAL_PREPAID_CREDIT": self = .partialCollectCreditPartialPrepaidCredit
        case "PARTIAL_COLLECT_CREDIT_CARD_PARTIAL_PREPAID_CASH": self = .partialCollectCreditCardPartialPrepaidCash
        case "PARTIAL_COLLECT_CREDIT_CARD_PARTIAL_PREPAID_CREDIT": self = .partialCollectCreditCardPartialPrepaidCredit
        case "PARTIAL_PREPAID_CASH_PARTIAL_COLLECT_CASH": self = .partialPrepaidCashPartialCollectCash
        case "PARTIAL_PREPAID_CREDIT_PARTIAL_COLLECT_CASH": self = .partialPrepaidCreditPartialCollectCash
        case "PARTIAL_PREPAID_CREDIT_CARD_PARTIAL_COLLECT_CASH": self = .partialPrepaidCreditCardPartialCollectCash
        case "PARTIAL_PREPAID_CREDIT_CARD_PARTIAL_COLLECT_CREDIT": self = .partialPrepaidCreditCardPartialCollectCredit
        case "PARTIAL_PREPAID_CREDIT_CARD_PARTIAL_COLLECT_CREDIT_CARD": self = .partialPrepaidCreditCardPartialCollectCreditCard
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .allChargesCollect: return "ALL_CHARGES_COLLECT"
        case .allChargesCollectByCreditCard: return "ALL_CHARGES_COLLECT_BY_CREDIT_CARD"
        case .allChargesCollectByGbl: return "ALL_CHARGES_COLLECT_BY_GBL"
        case .allChargesPrepaidCash: return "ALL_CHARGES_PREPAID_CASH"
        case .allChargesPrepaidCredit: return "ALL_CHARGES_PREPAID_CREDIT"
        case .allChargesPrepaidByCreditCard: return "ALL_CHARGES_PREPAID_BY_CREDIT_CARD"
        case .allChargesPrepaidByGbl: return "ALL_CHARGES_PREPAID_BY_GBL"
        case .destinationCollectCash: return "DESTINATION_COLLECT_CASH"
        case .destinationCollectCredit: return "DESTINATION_COLLECT_CREDIT"
        case .destinationCollectByMco: return "DESTINATION_COLLECT_BY_MCO"
        case .noCharge: return "NO_CHARGE"
        case .noWeightChargeOtherChargesCollect: return "NO_WEIGHT_CHARGE_OTHER_CHARGES_COLLECT"
        case .noWeightChargeOtherChargesPrepaidByCreditCard: return "NO_WEIGHT_CHARGE_OTHER_CHARGES_PREPAID_BY_CREDIT_CARD"
        case .noWeightChargeOtherChargesPrepaidByGbl: return "NO_WEIGHT_CHARGE_OTHER_CHARGES_PREPAID_BY_GBL"
        case .noWeightChargeOtherChargesPrepaidCash: return "NO_WEIGHT_CHARGE_OTHER_CHARGES_PREPAID_CASH"
        case .noWeightChargeOtherChargesPrepaidCredit: return "NO_WEIGHT_CHARGE_OTHER_CHARGES_PREPAID_CREDIT"
        case .partialCollectCreditPartialPrepaidCash: return "PARTIAL_COLLECT_CREDIT_PARTIAL_PREPAID_CASH"
        case .partialCollectCreditPartialPrepaidCredit: return "PARTIAL_COLLECT_CREDIT_PARTIAL_PREPAID_CREDIT"
        case .partialCollectCreditCardPartialPrepaidCash: return "PARTIAL_COLLECT_CREDIT_CARD_PARTIAL_PREPAID_CASH"
        case .partialCollectCreditCardPartialPrepaidCredit: return "PARTIAL_COLLECT_CREDIT_CARD_PARTIAL_PREPAID_CREDIT"
        case .partialPrepaidCashPartialCollectCash: return "PARTIAL_PREPAID_CASH_PARTIAL_COLLECT_CASH"
        case .partialPrepaidCreditPartialCollectCash: return "PARTIAL_PREPAID_CREDIT_PARTIAL_COLLECT_CASH"
        case .partialPrepaidCreditCardPartialCollectCash: return "PARTIAL_PREPAID_CREDIT_CARD_PARTIAL_COLLECT_CASH"
        case .partialPrepaidCreditCardPartialCollectCredit: return "PARTIAL_PREPAID_CREDIT_CARD_PARTIAL_COLLECT_CREDIT"
        case .partialPrepaidCreditCardPartialCollectCreditCard: return "PARTIAL_PREPAID_CREDIT_CARD_PARTIAL_COLLECT_CREDIT_CARD"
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