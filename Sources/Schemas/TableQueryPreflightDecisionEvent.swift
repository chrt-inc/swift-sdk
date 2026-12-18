import Foundation

public struct TableQueryPreflightDecisionEvent: Codable, Hashable, Sendable {
    /// Prompt the user can choose to send to ChrtGPT.
    public let chrtGptHandoffPrompt: String?
    /// The model's confidence that the proposed query fully satisfies the user's intent.
    public let confidence: Double
    public let outcome: TableQueryPreflightOutcomeEnum
    /// Complete versioned Orders query on resolved, optional preview on partial. Null means no replacement is proposed.
    public let query: OrdersForProvidersQuery?
    /// Server time from the start of preflight processing until this decision is ready to stream. Does not include running the table query.
    public let resolutionLatencyMs: Int
    public let table: OrdersForProviderOperators?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        chrtGptHandoffPrompt: String? = nil,
        confidence: Double,
        outcome: TableQueryPreflightOutcomeEnum,
        query: OrdersForProvidersQuery? = nil,
        resolutionLatencyMs: Int,
        table: OrdersForProviderOperators? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.chrtGptHandoffPrompt = chrtGptHandoffPrompt
        self.confidence = confidence
        self.outcome = outcome
        self.query = query
        self.resolutionLatencyMs = resolutionLatencyMs
        self.table = table
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.chrtGptHandoffPrompt = try container.decodeIfPresent(String.self, forKey: .chrtGptHandoffPrompt)
        self.confidence = try container.decode(Double.self, forKey: .confidence)
        self.outcome = try container.decode(TableQueryPreflightOutcomeEnum.self, forKey: .outcome)
        self.query = try container.decodeIfPresent(OrdersForProvidersQuery.self, forKey: .query)
        self.resolutionLatencyMs = try container.decode(Int.self, forKey: .resolutionLatencyMs)
        self.table = try container.decodeIfPresent(OrdersForProviderOperators.self, forKey: .table)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.chrtGptHandoffPrompt, forKey: .chrtGptHandoffPrompt)
        try container.encode(self.confidence, forKey: .confidence)
        try container.encode(self.outcome, forKey: .outcome)
        try container.encodeIfPresent(self.query, forKey: .query)
        try container.encode(self.resolutionLatencyMs, forKey: .resolutionLatencyMs)
        try container.encodeIfPresent(self.table, forKey: .table)
    }

    public enum OrdersForProviderOperators: String, Codable, Hashable, CaseIterable, Sendable {
        case ordersForProviderOperators = "orders_for_provider_operators"
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case chrtGptHandoffPrompt = "chrt_gpt_handoff_prompt"
        case confidence
        case outcome
        case query
        case resolutionLatencyMs = "resolution_latency_ms"
        case table
    }
}