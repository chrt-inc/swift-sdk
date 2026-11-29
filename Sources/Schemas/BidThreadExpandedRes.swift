import Foundation

public struct BidThreadExpandedRes: Codable, Hashable, Sendable {
    /// Cedar actions the caller may take on this bid thread, for showing or hiding controls. The route behind each action still checks.
    public let allowedActions: [BidThreadExpandedResAllowedActionsItem]
    public let bidThread: BidThread1
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        allowedActions: [BidThreadExpandedResAllowedActionsItem],
        bidThread: BidThread1,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.allowedActions = allowedActions
        self.bidThread = bidThread
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.allowedActions = try container.decode([BidThreadExpandedResAllowedActionsItem].self, forKey: .allowedActions)
        self.bidThread = try container.decode(BidThread1.self, forKey: .bidThread)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.allowedActions, forKey: .allowedActions)
        try container.encode(self.bidThread, forKey: .bidThread)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case allowedActions = "allowed_actions"
        case bidThread = "bid_thread"
    }
}