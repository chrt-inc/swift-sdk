import Foundation

/// Supply exactly one of `datetime` or `offset_seconds`.
public struct OrdersForProvidersFilterTime: Codable, Hashable, Sendable {
    public let datetime: OrdersForProvidersFixedTime?
    /// Seconds from query execution time: negative for the past, zero for now, positive for the future.
    public let offsetSeconds: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        datetime: OrdersForProvidersFixedTime? = nil,
        offsetSeconds: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.datetime = datetime
        self.offsetSeconds = offsetSeconds
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.datetime = try container.decodeIfPresent(OrdersForProvidersFixedTime.self, forKey: .datetime)
        self.offsetSeconds = try container.decodeIfPresent(Int.self, forKey: .offsetSeconds)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.datetime, forKey: .datetime)
        try container.encodeIfPresent(self.offsetSeconds, forKey: .offsetSeconds)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case datetime
        case offsetSeconds = "offset_seconds"
    }
}