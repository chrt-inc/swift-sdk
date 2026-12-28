import Foundation

public struct OrdersTableSuggestOrder: Codable, Hashable, Sendable {
    public let awbNumbers: [String]?
    /// Must be a URL-safe string of 1-64 characters. Allowed characters: A-Z, a-z, 0-9, '.', '_', '~', '-' (RFC 3986 unreserved).
    public let offChrtReferenceId: String?
    public let orderId: String
    public let shortId: String
    public let status: OrderStatusEnum1?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        awbNumbers: [String]? = nil,
        offChrtReferenceId: String? = nil,
        orderId: String,
        shortId: String,
        status: OrderStatusEnum1? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.awbNumbers = awbNumbers
        self.offChrtReferenceId = offChrtReferenceId
        self.orderId = orderId
        self.shortId = shortId
        self.status = status
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.awbNumbers = try container.decodeIfPresent([String].self, forKey: .awbNumbers)
        self.offChrtReferenceId = try container.decodeIfPresent(String.self, forKey: .offChrtReferenceId)
        self.orderId = try container.decode(String.self, forKey: .orderId)
        self.shortId = try container.decode(String.self, forKey: .shortId)
        self.status = try container.decodeIfPresent(OrderStatusEnum1.self, forKey: .status)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.awbNumbers, forKey: .awbNumbers)
        try container.encodeIfPresent(self.offChrtReferenceId, forKey: .offChrtReferenceId)
        try container.encode(self.orderId, forKey: .orderId)
        try container.encode(self.shortId, forKey: .shortId)
        try container.encodeIfPresent(self.status, forKey: .status)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case awbNumbers = "awb_numbers"
        case offChrtReferenceId = "off_chrt_reference_id"
        case orderId = "order_id"
        case shortId = "short_id"
        case status
    }
}