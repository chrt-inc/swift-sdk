import Foundation

public struct CoordinatorAssignedUserFacetCount: Codable, Hashable, Sendable {
    /// None if the user has no name on file.
    public let name: String?
    public let orderCount: Int
    /// Must be a string starting with `user_`
    public let value: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        name: String? = nil,
        orderCount: Int,
        value: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.name = name
        self.orderCount = orderCount
        self.value = value
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.orderCount = try container.decode(Int.self, forKey: .orderCount)
        self.value = try container.decode(String.self, forKey: .value)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encode(self.orderCount, forKey: .orderCount)
        try container.encode(self.value, forKey: .value)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case name
        case orderCount = "order_count"
        case value
    }
}