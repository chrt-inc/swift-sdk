import Foundation

/// Match any single planned window on the task.
///
/// For overlaps, a missing left or right boundary is unbounded, but at least
/// one boundary must exist. For ends_in, the right boundary must exist and
/// fall in the search range.
public struct OrdersForProvidersPlannedWindowFilter: Codable, Hashable, Sendable {
    /// Exclusive end.
    public let endOffsetSeconds: Int
    /// Match a window overlapping the range or ending within it.
    public let mode: OrdersForProvidersPlannedWindowMode
    /// Inclusive start.
    public let startOffsetSeconds: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        endOffsetSeconds: Int,
        mode: OrdersForProvidersPlannedWindowMode,
        startOffsetSeconds: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.endOffsetSeconds = endOffsetSeconds
        self.mode = mode
        self.startOffsetSeconds = startOffsetSeconds
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.endOffsetSeconds = try container.decode(Int.self, forKey: .endOffsetSeconds)
        self.mode = try container.decode(OrdersForProvidersPlannedWindowMode.self, forKey: .mode)
        self.startOffsetSeconds = try container.decode(Int.self, forKey: .startOffsetSeconds)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.endOffsetSeconds, forKey: .endOffsetSeconds)
        try container.encode(self.mode, forKey: .mode)
        try container.encode(self.startOffsetSeconds, forKey: .startOffsetSeconds)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case endOffsetSeconds = "end_offset_seconds"
        case mode
        case startOffsetSeconds = "start_offset_seconds"
    }
}