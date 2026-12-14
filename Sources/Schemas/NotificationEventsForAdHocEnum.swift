import Foundation

/// Limited notification events for ad-hoc per-subject notifications.
///
/// Set per order or per tracking session for any contact.
/// Limited scope since it can go  outside the org, e.g. share order completion but probably not billing events
public enum NotificationEventsForAdHocEnum: String, Codable, Hashable, CaseIterable, Sendable {
    case shippingOrderStaged = "shipping.order.staged"
    case shippingOrderCompleted = "shipping.order.completed"
    case shippingAirWaybillBooked = "shipping.air_waybill.booked"
    case shippingAirWaybillFreightOnHand = "shipping.air_waybill.freight_on_hand"
    case shippingAirWaybillReceivedFromShipper = "shipping.air_waybill.received_from_shipper"
    case shippingAirWaybillManifested = "shipping.air_waybill.manifested"
    case shippingAirWaybillDeparted = "shipping.air_waybill.departed"
    case shippingAirWaybillArrived = "shipping.air_waybill.arrived"
    case shippingAirWaybillReceivedFromFlight = "shipping.air_waybill.received_from_flight"
    case shippingAirWaybillTransferred = "shipping.air_waybill.transferred"
    case shippingAirWaybillTransferManifested = "shipping.air_waybill.transfer_manifested"
    case shippingAirWaybillConsigneeNotified = "shipping.air_waybill.consignee_notified"
    case shippingAirWaybillDocumentsReceived = "shipping.air_waybill.documents_received"
    case shippingAirWaybillDocumentsDelivered = "shipping.air_waybill.documents_delivered"
    case shippingAirWaybillCustomsStatus = "shipping.air_waybill.customs_status"
    case shippingAirWaybillCustomsCleared = "shipping.air_waybill.customs_cleared"
    case shippingAirWaybillDelivered = "shipping.air_waybill.delivered"
    case shippingAirWaybillDiscrepancy = "shipping.air_waybill.discrepancy"
    case trackingSessionGeofenceEntered = "tracking.session.geofence_entered"
}