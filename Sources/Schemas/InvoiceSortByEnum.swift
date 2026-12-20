import Foundation

public enum InvoiceSortByEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case createdAtTimestamp
    case lastEditedAtTimestamp
    case totalAmount
    case status
    case invoiceType
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.createdAtTimestamp, .lastEditedAtTimestamp, .totalAmount, .status, .invoiceType]

    public init(rawValue: String) {
        switch rawValue {
        case "created_at_timestamp": self = .createdAtTimestamp
        case "last_edited_at_timestamp": self = .lastEditedAtTimestamp
        case "total_amount": self = .totalAmount
        case "status": self = .status
        case "invoice_type": self = .invoiceType
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .createdAtTimestamp: return "created_at_timestamp"
        case .lastEditedAtTimestamp: return "last_edited_at_timestamp"
        case .totalAmount: return "total_amount"
        case .status: return "status"
        case .invoiceType: return "invoice_type"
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