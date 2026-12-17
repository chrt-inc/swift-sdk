import Foundation

public struct TableQueryPreflightStartedEvent: Codable, Hashable, Sendable {
    public let table: OrdersForProviderOperators?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        table: OrdersForProviderOperators? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.table = table
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.table = try container.decodeIfPresent(OrdersForProviderOperators.self, forKey: .table)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.table, forKey: .table)
    }

    public enum OrdersForProviderOperators: String, Codable, Hashable, CaseIterable, Sendable {
        case ordersForProviderOperators = "orders_for_provider_operators"
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case table
    }
}