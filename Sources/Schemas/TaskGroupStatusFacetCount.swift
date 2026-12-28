import Foundation

public struct TaskGroupStatusFacetCount: Codable, Hashable, Sendable {
    public let orderCount: Int
    public let value: TaskGroupStatusEnum1
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        orderCount: Int,
        value: TaskGroupStatusEnum1,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.orderCount = orderCount
        self.value = value
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.orderCount = try container.decode(Int.self, forKey: .orderCount)
        self.value = try container.decode(TaskGroupStatusEnum1.self, forKey: .value)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.orderCount, forKey: .orderCount)
        try container.encode(self.value, forKey: .value)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case orderCount = "order_count"
        case value
    }
}