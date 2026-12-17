import Foundation

public struct TableQueryPreflightCompletedEvent: Codable, Hashable, Sendable {
    public let summaryText: String
    /// Server time from the start of preflight processing through summary generation.
    public let totalLatencyMs: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        summaryText: String,
        totalLatencyMs: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.summaryText = summaryText
        self.totalLatencyMs = totalLatencyMs
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.summaryText = try container.decode(String.self, forKey: .summaryText)
        self.totalLatencyMs = try container.decode(Int.self, forKey: .totalLatencyMs)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.summaryText, forKey: .summaryText)
        try container.encode(self.totalLatencyMs, forKey: .totalLatencyMs)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case summaryText = "summary_text"
        case totalLatencyMs = "total_latency_ms"
    }
}