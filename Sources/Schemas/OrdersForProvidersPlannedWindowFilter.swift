import Foundation

/// Match a task with any planned window overlapping the range.
///
/// A window with only one boundary is the instant at that boundary: "deliver by
/// 5pm" matches only a range containing 5pm.
public struct OrdersForProvidersPlannedWindowFilter: Codable, Hashable, Sendable {
    /// Exclusive end.
    public let endOffsetSeconds: Int
    /// Inclusive start.
    public let startOffsetSeconds: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        endOffsetSeconds: Int,
        startOffsetSeconds: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.endOffsetSeconds = endOffsetSeconds
        self.startOffsetSeconds = startOffsetSeconds
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.endOffsetSeconds = try container.decode(Int.self, forKey: .endOffsetSeconds)
        self.startOffsetSeconds = try container.decode(Int.self, forKey: .startOffsetSeconds)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.endOffsetSeconds, forKey: .endOffsetSeconds)
        try container.encode(self.startOffsetSeconds, forKey: .startOffsetSeconds)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case endOffsetSeconds = "end_offset_seconds"
        case startOffsetSeconds = "start_offset_seconds"
    }
}