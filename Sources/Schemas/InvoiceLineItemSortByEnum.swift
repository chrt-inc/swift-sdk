import Foundation

public enum InvoiceLineItemSortByEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case createdAtTimestamp
    case lastEditedAtTimestamp
    case description
    case quantity
    case unitPrice
    case invoiceType
    case currencyCode
    case lineItemType
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.createdAtTimestamp, .lastEditedAtTimestamp, .description, .quantity, .unitPrice, .invoiceType, .currencyCode, .lineItemType]

    public init(rawValue: String) {
        switch rawValue {
        case "created_at_timestamp": self = .createdAtTimestamp
        case "last_edited_at_timestamp": self = .lastEditedAtTimestamp
        case "description": self = .description
        case "quantity": self = .quantity
        case "unit_price": self = .unitPrice
        case "invoice_type": self = .invoiceType
        case "currency_code": self = .currencyCode
        case "line_item_type": self = .lineItemType
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .createdAtTimestamp: return "created_at_timestamp"
        case .lastEditedAtTimestamp: return "last_edited_at_timestamp"
        case .description: return "description"
        case .quantity: return "quantity"
        case .unitPrice: return "unit_price"
        case .invoiceType: return "invoice_type"
        case .currencyCode: return "currency_code"
        case .lineItemType: return "line_item_type"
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