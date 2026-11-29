import Foundation

public enum IntegrationsActionEnum: String, Codable, Hashable, CaseIterable, Sendable {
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
}