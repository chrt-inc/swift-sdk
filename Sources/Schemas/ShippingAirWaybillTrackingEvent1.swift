import Foundation

public struct ShippingAirWaybillTrackingEvent1: Codable, Hashable, Sendable {
    /// IATA status code, e.g. DEP
    public let code: String
    /// The airline's description of the event
    public let description: String?
    /// When the event happened, as CargoAi reported it: ISO 8601 in the airport's local time with its UTC offset, e.g. 2026-07-07T12:22:00-04:00
    public let eventDate: String?
    /// Airport where the event happened (IATA code)
    public let eventLocation: String?
    public let flightNumber: String?
    /// The shipping.air_waybill.* notification event for this status code
    public let notificationEvent: NotificationEventsForOrgsEnum
    public let pieces: String?
    public let weight: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        code: String,
        description: String? = nil,
        eventDate: String? = nil,
        eventLocation: String? = nil,
        flightNumber: String? = nil,
        notificationEvent: NotificationEventsForOrgsEnum,
        pieces: String? = nil,
        weight: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.code = code
        self.description = description
        self.eventDate = eventDate
        self.eventLocation = eventLocation
        self.flightNumber = flightNumber
        self.notificationEvent = notificationEvent
        self.pieces = pieces
        self.weight = weight
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.code = try container.decode(String.self, forKey: .code)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.eventDate = try container.decodeIfPresent(String.self, forKey: .eventDate)
        self.eventLocation = try container.decodeIfPresent(String.self, forKey: .eventLocation)
        self.flightNumber = try container.decodeIfPresent(String.self, forKey: .flightNumber)
        self.notificationEvent = try container.decode(NotificationEventsForOrgsEnum.self, forKey: .notificationEvent)
        self.pieces = try container.decodeIfPresent(String.self, forKey: .pieces)
        self.weight = try container.decodeIfPresent(String.self, forKey: .weight)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.code, forKey: .code)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.eventDate, forKey: .eventDate)
        try container.encodeIfPresent(self.eventLocation, forKey: .eventLocation)
        try container.encodeIfPresent(self.flightNumber, forKey: .flightNumber)
        try container.encode(self.notificationEvent, forKey: .notificationEvent)
        try container.encodeIfPresent(self.pieces, forKey: .pieces)
        try container.encodeIfPresent(self.weight, forKey: .weight)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case code
        case description
        case eventDate = "event_date"
        case eventLocation = "event_location"
        case flightNumber = "flight_number"
        case notificationEvent = "notification_event"
        case pieces
        case weight
    }
}