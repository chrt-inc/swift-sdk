import Foundation

/// A charge with no tax because its stops are in different or overlapping tax zones.
public struct UnresolvedTaxCharge1: Codable, Hashable, Sendable {
    public let invoiceLineItemId: String
    public let taskIds: [String]?
    public let taskShortIds: [String]?
    public let taxConfigurationIds: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        invoiceLineItemId: String,
        taskIds: [String]? = nil,
        taskShortIds: [String]? = nil,
        taxConfigurationIds: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.invoiceLineItemId = invoiceLineItemId
        self.taskIds = taskIds
        self.taskShortIds = taskShortIds
        self.taxConfigurationIds = taxConfigurationIds
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.invoiceLineItemId = try container.decode(String.self, forKey: .invoiceLineItemId)
        self.taskIds = try container.decodeIfPresent([String].self, forKey: .taskIds)
        self.taskShortIds = try container.decodeIfPresent([String].self, forKey: .taskShortIds)
        self.taxConfigurationIds = try container.decodeIfPresent([String].self, forKey: .taxConfigurationIds)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.invoiceLineItemId, forKey: .invoiceLineItemId)
        try container.encodeIfPresent(self.taskIds, forKey: .taskIds)
        try container.encodeIfPresent(self.taskShortIds, forKey: .taskShortIds)
        try container.encodeIfPresent(self.taxConfigurationIds, forKey: .taxConfigurationIds)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case invoiceLineItemId = "invoice_line_item_id"
        case taskIds = "task_ids"
        case taskShortIds = "task_short_ids"
        case taxConfigurationIds = "tax_configuration_ids"
    }
}