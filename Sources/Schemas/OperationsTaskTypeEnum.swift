import Foundation

/// Coarse functional buckets a dispatcher batch-processes (powers the
/// per-type functional-queue index). Granular SOP specifics live in the Task's
/// `title`/`description`, not here.
///
/// Ordered roughly along the shipment lifecycle (review -> quote -> research ->
/// book -> dispatch -> track/verify -> contact -> billing). The buckets are the
/// distinct *modes of work* an operator sits down and batches; the exact SOP
/// step (e.g. "Send Shipping Label", "CBC Call", "Get Pack Time") is captured
/// in the title.
///
/// Contact is split by *who* (customer, agent, airline, other), not by
/// *channel* (call vs. email) — the recipient is what a dispatcher batches
/// around, and the channel is captured in title/description detail.
public enum OperationsTaskTypeEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case reviewOrderDetails
    case quote
    case flightCheck
    case facilityCheck
    case weatherCheck
    case bookCargo
    case dispatch
    case customs
    case trackAndVerify
    case contactCustomer
    case contactAgent
    case contactAirline
    case contactOther
    case finalizeBilling
    case custom
    case other
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.reviewOrderDetails, .quote, .flightCheck, .facilityCheck, .weatherCheck, .bookCargo, .dispatch, .customs, .trackAndVerify, .contactCustomer, .contactAgent, .contactAirline, .contactOther, .finalizeBilling, .custom, .other]

    public init(rawValue: String) {
        switch rawValue {
        case "review_order_details": self = .reviewOrderDetails
        case "quote": self = .quote
        case "flight_check": self = .flightCheck
        case "facility_check": self = .facilityCheck
        case "weather_check": self = .weatherCheck
        case "book_cargo": self = .bookCargo
        case "dispatch": self = .dispatch
        case "customs": self = .customs
        case "track_and_verify": self = .trackAndVerify
        case "contact_customer": self = .contactCustomer
        case "contact_agent": self = .contactAgent
        case "contact_airline": self = .contactAirline
        case "contact_other": self = .contactOther
        case "finalize_billing": self = .finalizeBilling
        case "custom": self = .custom
        case "other": self = .other
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .reviewOrderDetails: return "review_order_details"
        case .quote: return "quote"
        case .flightCheck: return "flight_check"
        case .facilityCheck: return "facility_check"
        case .weatherCheck: return "weather_check"
        case .bookCargo: return "book_cargo"
        case .dispatch: return "dispatch"
        case .customs: return "customs"
        case .trackAndVerify: return "track_and_verify"
        case .contactCustomer: return "contact_customer"
        case .contactAgent: return "contact_agent"
        case .contactAirline: return "contact_airline"
        case .contactOther: return "contact_other"
        case .finalizeBilling: return "finalize_billing"
        case .custom: return "custom"
        case .other: return "other"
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