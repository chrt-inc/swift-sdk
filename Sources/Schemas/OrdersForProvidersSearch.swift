import Foundation

/// Free text only for literal text that isn't a named entity.
///
/// Shippers, executors, labels, and other named things are filters, not search.
public struct OrdersForProvidersSearch: Codable, Hashable, Sendable {
    /// order_references: order short IDs, off-CHRT reference IDs, and AWB numbers that equal or start with the text, ignoring case and punctuation; an AWB serial without the airline prefix also matches. task_locations: stop names and addresses on visible tasks.
    public let target: OrdersForProvidersSearchTarget
    public let text: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        target: OrdersForProvidersSearchTarget,
        text: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.target = target
        self.text = text
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.target = try container.decode(OrdersForProvidersSearchTarget.self, forKey: .target)
        self.text = try container.decode(String.self, forKey: .text)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.target, forKey: .target)
        try container.encode(self.text, forKey: .text)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case target
        case text
    }
}