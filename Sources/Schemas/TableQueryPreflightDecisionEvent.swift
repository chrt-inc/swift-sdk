import Foundation

public struct TableQueryPreflightDecisionEvent: Codable, Hashable, Sendable {
    /// Prompt the user can choose to send to ChrtGPT for what the query can't cover. Null when the query fully represents the prompt.
    public let chrtGptHandoffPrompt: String?
    /// Server time from the start of preflight processing until this decision is ready to stream. Does not include running the table query.
    public let latencyMs: Int
    /// Proposed Orders table query. Null when no query can help.
    public let query: OrdersForProvidersTableReq?
    /// Short label for the proposed change.
    public let summaryText: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        chrtGptHandoffPrompt: String? = nil,
        latencyMs: Int,
        query: OrdersForProvidersTableReq? = nil,
        summaryText: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.chrtGptHandoffPrompt = chrtGptHandoffPrompt
        self.latencyMs = latencyMs
        self.query = query
        self.summaryText = summaryText
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.chrtGptHandoffPrompt = try container.decodeIfPresent(String.self, forKey: .chrtGptHandoffPrompt)
        self.latencyMs = try container.decode(Int.self, forKey: .latencyMs)
        self.query = try container.decodeIfPresent(OrdersForProvidersTableReq.self, forKey: .query)
        self.summaryText = try container.decode(String.self, forKey: .summaryText)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.chrtGptHandoffPrompt, forKey: .chrtGptHandoffPrompt)
        try container.encode(self.latencyMs, forKey: .latencyMs)
        try container.encodeIfPresent(self.query, forKey: .query)
        try container.encode(self.summaryText, forKey: .summaryText)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case chrtGptHandoffPrompt = "chrt_gpt_handoff_prompt"
        case latencyMs = "latency_ms"
        case query
        case summaryText = "summary_text"
    }
}