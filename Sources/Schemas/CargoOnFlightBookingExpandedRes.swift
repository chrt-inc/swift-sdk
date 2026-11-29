import Foundation

public struct CargoOnFlightBookingExpandedRes: Codable, Hashable, Sendable {
    /// Cedar actions the caller may take on this cargo-on-flight booking, for showing or hiding controls. The route behind each action still checks.
    public let allowedActions: [CargoOnFlightBookingExpandedResAllowedActionsItem]
    public let cargoOnFlightBooking: CargoOnFlightBooking1
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        allowedActions: [CargoOnFlightBookingExpandedResAllowedActionsItem],
        cargoOnFlightBooking: CargoOnFlightBooking1,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.allowedActions = allowedActions
        self.cargoOnFlightBooking = cargoOnFlightBooking
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.allowedActions = try container.decode([CargoOnFlightBookingExpandedResAllowedActionsItem].self, forKey: .allowedActions)
        self.cargoOnFlightBooking = try container.decode(CargoOnFlightBooking1.self, forKey: .cargoOnFlightBooking)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.allowedActions, forKey: .allowedActions)
        try container.encode(self.cargoOnFlightBooking, forKey: .cargoOnFlightBooking)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case allowedActions = "allowed_actions"
        case cargoOnFlightBooking = "cargo_on_flight_booking"
    }
}