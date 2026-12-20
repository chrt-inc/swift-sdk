import Foundation

/// https://github.com/champ-cargosystems-gmbh/cargojson.champ.aero/blob/master/src/main/java/aero/champ/cargojson/common/AccountingInformationIdentifier.java
public enum CargojsonAccountingInformationIdentifier: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case creditCardNumber
    case creditCardExpiryDate
    case creditCardIssuanceName
    case generalInformation
    case governmentBillOfLading
    case miscellaneousChargeOrder
    case modeOfSettlement
    case returnToOrigin
    case shippersReferenceNumber
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.creditCardNumber, .creditCardExpiryDate, .creditCardIssuanceName, .generalInformation, .governmentBillOfLading, .miscellaneousChargeOrder, .modeOfSettlement, .returnToOrigin, .shippersReferenceNumber]

    public init(rawValue: String) {
        switch rawValue {
        case "CreditCardNumber": self = .creditCardNumber
        case "CreditCardExpiryDate": self = .creditCardExpiryDate
        case "CreditCardIssuanceName": self = .creditCardIssuanceName
        case "GeneralInformation": self = .generalInformation
        case "GovernmentBillOfLading": self = .governmentBillOfLading
        case "MiscellaneousChargeOrder": self = .miscellaneousChargeOrder
        case "ModeOfSettlement": self = .modeOfSettlement
        case "ReturnToOrigin": self = .returnToOrigin
        case "ShippersReferenceNumber": self = .shippersReferenceNumber
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .creditCardNumber: return "CreditCardNumber"
        case .creditCardExpiryDate: return "CreditCardExpiryDate"
        case .creditCardIssuanceName: return "CreditCardIssuanceName"
        case .generalInformation: return "GeneralInformation"
        case .governmentBillOfLading: return "GovernmentBillOfLading"
        case .miscellaneousChargeOrder: return "MiscellaneousChargeOrder"
        case .modeOfSettlement: return "ModeOfSettlement"
        case .returnToOrigin: return "ReturnToOrigin"
        case .shippersReferenceNumber: return "ShippersReferenceNumber"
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