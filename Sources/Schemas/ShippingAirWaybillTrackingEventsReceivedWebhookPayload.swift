import Foundation

public struct ShippingAirWaybillTrackingEventsReceivedWebhookPayload: Codable, Hashable, Sendable {
    /// The air waybill number
    public let airWaybillNumber: String
    /// UTC timestamp when the event occurred
    public let eventTimestamp: Date
    public let eventType: ShippingAirWaybillTrackingEventsReceived?
    /// An order with cargo on the air waybill
    public let orderId: String
    /// The new tracking events in this update, in the order reported
    public let trackingEvents: [ShippingAirWaybillTrackingEvent1]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        airWaybillNumber: String,
        eventTimestamp: Date,
        eventType: ShippingAirWaybillTrackingEventsReceived? = nil,
        orderId: String,
        trackingEvents: [ShippingAirWaybillTrackingEvent1],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.airWaybillNumber = airWaybillNumber
        self.eventTimestamp = eventTimestamp
        self.eventType = eventType
        self.orderId = orderId
        self.trackingEvents = trackingEvents
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.airWaybillNumber = try container.decode(String.self, forKey: .airWaybillNumber)
        self.eventTimestamp = try container.decode(Date.self, forKey: .eventTimestamp)
        self.eventType = try container.decodeIfPresent(ShippingAirWaybillTrackingEventsReceived.self, forKey: .eventType)
        self.orderId = try container.decode(String.self, forKey: .orderId)
        self.trackingEvents = try container.decode([ShippingAirWaybillTrackingEvent1].self, forKey: .trackingEvents)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.airWaybillNumber, forKey: .airWaybillNumber)
        try container.encode(self.eventTimestamp, forKey: .eventTimestamp)
        try container.encodeIfPresent(self.eventType, forKey: .eventType)
        try container.encode(self.orderId, forKey: .orderId)
        try container.encode(self.trackingEvents, forKey: .trackingEvents)
    }

    public enum ShippingAirWaybillTrackingEventsReceived: String, Codable, Hashable, CaseIterable, Sendable {
        case shippingAirWaybillTrackingEventsReceived = "shipping.air_waybill.tracking_events_received"
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case airWaybillNumber = "air_waybill_number"
        case eventTimestamp = "event_timestamp"
        case eventType = "event_type"
        case orderId = "order_id"
        case trackingEvents = "tracking_events"
    }
}