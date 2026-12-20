import Foundation

public enum CreateInvoiceLineItemsFromAwbCostsRejectedReasonEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case alreadyBilled
    case multipleOrders
    case noFlightBooking
    case notResolvable
    case trackedOnly
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.alreadyBilled, .multipleOrders, .noFlightBooking, .notResolvable, .trackedOnly]

    public init(rawValue: String) {
        switch rawValue {
        case "already_billed": self = .alreadyBilled
        case "multiple_orders": self = .multipleOrders
        case "no_flight_booking": self = .noFlightBooking
        case "not_resolvable": self = .notResolvable
        case "tracked_only": self = .trackedOnly
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .alreadyBilled: return "already_billed"
        case .multipleOrders: return "multiple_orders"
        case .noFlightBooking: return "no_flight_booking"
        case .notResolvable: return "not_resolvable"
        case .trackedOnly: return "tracked_only"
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