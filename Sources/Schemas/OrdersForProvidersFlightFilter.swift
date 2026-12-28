import Foundation

/// Match a task group with a flight leg matching every supplied field.
///
/// Supply at least one field. Over 1000 matching task groups, counted across all
/// organizations, returns 422; narrow the departure range.
public struct OrdersForProvidersFlightFilter: Codable, Hashable, Sendable {
    /// Exclusive end on the scheduled departure.
    public let departureEndOffsetSeconds: Int?
    /// Inclusive start on the scheduled departure.
    public let departureStartOffsetSeconds: Int?
    /// Arrival airport.
    public let destinationIata: String?
    /// Ignores case and punctuation, so `UA 456` matches `UA456`. A carrier code followed by a number also matches a leg storing only the number with that `carrier_iata`.
    public let flightNumber: String?
    /// Departure airport.
    public let originIata: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        departureEndOffsetSeconds: Int? = nil,
        departureStartOffsetSeconds: Int? = nil,
        destinationIata: String? = nil,
        flightNumber: String? = nil,
        originIata: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.departureEndOffsetSeconds = departureEndOffsetSeconds
        self.departureStartOffsetSeconds = departureStartOffsetSeconds
        self.destinationIata = destinationIata
        self.flightNumber = flightNumber
        self.originIata = originIata
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.departureEndOffsetSeconds = try container.decodeIfPresent(Int.self, forKey: .departureEndOffsetSeconds)
        self.departureStartOffsetSeconds = try container.decodeIfPresent(Int.self, forKey: .departureStartOffsetSeconds)
        self.destinationIata = try container.decodeIfPresent(String.self, forKey: .destinationIata)
        self.flightNumber = try container.decodeIfPresent(String.self, forKey: .flightNumber)
        self.originIata = try container.decodeIfPresent(String.self, forKey: .originIata)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.departureEndOffsetSeconds, forKey: .departureEndOffsetSeconds)
        try container.encodeIfPresent(self.departureStartOffsetSeconds, forKey: .departureStartOffsetSeconds)
        try container.encodeIfPresent(self.destinationIata, forKey: .destinationIata)
        try container.encodeIfPresent(self.flightNumber, forKey: .flightNumber)
        try container.encodeIfPresent(self.originIata, forKey: .originIata)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case departureEndOffsetSeconds = "departure_end_offset_seconds"
        case departureStartOffsetSeconds = "departure_start_offset_seconds"
        case destinationIata = "destination_iata"
        case flightNumber = "flight_number"
        case originIata = "origin_iata"
    }
}