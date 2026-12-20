import Foundation

public enum IntegrationsActionEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case searchAirCanadaBooking
    case bookAirCanadaBooking
    case cancelAirCanadaBooking
    case listCargoAiAirWaybillMessages
    case sendCargoAiAirWaybill
    case simulateCargoAiAirlineResponse
    case searchCargoAiBooking
    case continueCargoAiBookingSearch
    case bookCargoAiBooking
    case refreshCargoAiBooking
    case cancelCargoAiBooking
    case listCargoAiTrackAndTraceSubscriptionsByTaskGroup
    case getWebCargoEmbed
    case readAirWaybillIntegration
    case readAirWaybillConfirmations
    case readAirWaybillFlightStatuses
    case createAirWaybillIntegration
    case updateAirWaybillIntegration
    case submitAirWaybillIntegration
    case generateAirWaybillPdf
    case readCargoAiTrackAndTraceSubscription
    case readCargoAiTrackAndTraceUpdates
    case subscribeCargoAiTrackAndTrace
    case readWebCargoBooking
    case syncWebCargoBooking
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.searchAirCanadaBooking, .bookAirCanadaBooking, .cancelAirCanadaBooking, .listCargoAiAirWaybillMessages, .sendCargoAiAirWaybill, .simulateCargoAiAirlineResponse, .searchCargoAiBooking, .continueCargoAiBookingSearch, .bookCargoAiBooking, .refreshCargoAiBooking, .cancelCargoAiBooking, .listCargoAiTrackAndTraceSubscriptionsByTaskGroup, .getWebCargoEmbed, .readAirWaybillIntegration, .readAirWaybillConfirmations, .readAirWaybillFlightStatuses, .createAirWaybillIntegration, .updateAirWaybillIntegration, .submitAirWaybillIntegration, .generateAirWaybillPdf, .readCargoAiTrackAndTraceSubscription, .readCargoAiTrackAndTraceUpdates, .subscribeCargoAiTrackAndTrace, .readWebCargoBooking, .syncWebCargoBooking]

    public init(rawValue: String) {
        switch rawValue {
        case "searchAirCanadaBooking": self = .searchAirCanadaBooking
        case "bookAirCanadaBooking": self = .bookAirCanadaBooking
        case "cancelAirCanadaBooking": self = .cancelAirCanadaBooking
        case "listCargoAiAirWaybillMessages": self = .listCargoAiAirWaybillMessages
        case "sendCargoAiAirWaybill": self = .sendCargoAiAirWaybill
        case "simulateCargoAiAirlineResponse": self = .simulateCargoAiAirlineResponse
        case "searchCargoAiBooking": self = .searchCargoAiBooking
        case "continueCargoAiBookingSearch": self = .continueCargoAiBookingSearch
        case "bookCargoAiBooking": self = .bookCargoAiBooking
        case "refreshCargoAiBooking": self = .refreshCargoAiBooking
        case "cancelCargoAiBooking": self = .cancelCargoAiBooking
        case "listCargoAiTrackAndTraceSubscriptionsByTaskGroup": self = .listCargoAiTrackAndTraceSubscriptionsByTaskGroup
        case "getWebCargoEmbed": self = .getWebCargoEmbed
        case "readAirWaybillIntegration": self = .readAirWaybillIntegration
        case "readAirWaybillConfirmations": self = .readAirWaybillConfirmations
        case "readAirWaybillFlightStatuses": self = .readAirWaybillFlightStatuses
        case "createAirWaybillIntegration": self = .createAirWaybillIntegration
        case "updateAirWaybillIntegration": self = .updateAirWaybillIntegration
        case "submitAirWaybillIntegration": self = .submitAirWaybillIntegration
        case "generateAirWaybillPdf": self = .generateAirWaybillPdf
        case "readCargoAiTrackAndTraceSubscription": self = .readCargoAiTrackAndTraceSubscription
        case "readCargoAiTrackAndTraceUpdates": self = .readCargoAiTrackAndTraceUpdates
        case "subscribeCargoAiTrackAndTrace": self = .subscribeCargoAiTrackAndTrace
        case "readWebCargoBooking": self = .readWebCargoBooking
        case "syncWebCargoBooking": self = .syncWebCargoBooking
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .searchAirCanadaBooking: return "searchAirCanadaBooking"
        case .bookAirCanadaBooking: return "bookAirCanadaBooking"
        case .cancelAirCanadaBooking: return "cancelAirCanadaBooking"
        case .listCargoAiAirWaybillMessages: return "listCargoAiAirWaybillMessages"
        case .sendCargoAiAirWaybill: return "sendCargoAiAirWaybill"
        case .simulateCargoAiAirlineResponse: return "simulateCargoAiAirlineResponse"
        case .searchCargoAiBooking: return "searchCargoAiBooking"
        case .continueCargoAiBookingSearch: return "continueCargoAiBookingSearch"
        case .bookCargoAiBooking: return "bookCargoAiBooking"
        case .refreshCargoAiBooking: return "refreshCargoAiBooking"
        case .cancelCargoAiBooking: return "cancelCargoAiBooking"
        case .listCargoAiTrackAndTraceSubscriptionsByTaskGroup: return "listCargoAiTrackAndTraceSubscriptionsByTaskGroup"
        case .getWebCargoEmbed: return "getWebCargoEmbed"
        case .readAirWaybillIntegration: return "readAirWaybillIntegration"
        case .readAirWaybillConfirmations: return "readAirWaybillConfirmations"
        case .readAirWaybillFlightStatuses: return "readAirWaybillFlightStatuses"
        case .createAirWaybillIntegration: return "createAirWaybillIntegration"
        case .updateAirWaybillIntegration: return "updateAirWaybillIntegration"
        case .submitAirWaybillIntegration: return "submitAirWaybillIntegration"
        case .generateAirWaybillPdf: return "generateAirWaybillPdf"
        case .readCargoAiTrackAndTraceSubscription: return "readCargoAiTrackAndTraceSubscription"
        case .readCargoAiTrackAndTraceUpdates: return "readCargoAiTrackAndTraceUpdates"
        case .subscribeCargoAiTrackAndTrace: return "subscribeCargoAiTrackAndTrace"
        case .readWebCargoBooking: return "readWebCargoBooking"
        case .syncWebCargoBooking: return "syncWebCargoBooking"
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