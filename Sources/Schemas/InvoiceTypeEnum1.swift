import Foundation

public enum InvoiceTypeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case accountsReceivable
    case accountsPayable
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.accountsReceivable, .accountsPayable]

    public init(rawValue: String) {
        switch rawValue {
        case "accounts_receivable": self = .accountsReceivable
        case "accounts_payable": self = .accountsPayable
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .accountsReceivable: return "accounts_receivable"
        case .accountsPayable: return "accounts_payable"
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