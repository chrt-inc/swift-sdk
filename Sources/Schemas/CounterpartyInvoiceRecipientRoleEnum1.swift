import Foundation

public enum CounterpartyInvoiceRecipientRoleEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case accountsPayable
    case billingContact
    case copy
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.accountsPayable, .billingContact, .copy]

    public init(rawValue: String) {
        switch rawValue {
        case "accounts_payable": self = .accountsPayable
        case "billing_contact": self = .billingContact
        case "copy": self = .copy
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .accountsPayable: return "accounts_payable"
        case .billingContact: return "billing_contact"
        case .copy: return "copy"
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