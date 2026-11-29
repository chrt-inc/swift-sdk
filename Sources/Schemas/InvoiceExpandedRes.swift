import Foundation

public struct InvoiceExpandedRes: Codable, Hashable, Sendable {
    /// Cedar actions the caller may take on this invoice, for showing or hiding controls. The route behind each action still checks.
    public let allowedActions: [InvoiceExpandedResAllowedActionsItem]
    public let counterpartyAccounts: [Account1]?
    public let counterpartyDriver: Driver1?
    public let counterpartyOffChrtOrgData: OffChrtOrgData1?
    public let counterpartyOrg: OrgPublicData1?
    public let invoice: Invoice1
    public let invoiceLineItems: [InvoiceLineItemExpandedRes]?
    public let voidedInvoiceLineItems: [InvoiceVoidedLineItemExpandedRes]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        allowedActions: [InvoiceExpandedResAllowedActionsItem],
        counterpartyAccounts: [Account1]? = nil,
        counterpartyDriver: Driver1? = nil,
        counterpartyOffChrtOrgData: OffChrtOrgData1? = nil,
        counterpartyOrg: OrgPublicData1? = nil,
        invoice: Invoice1,
        invoiceLineItems: [InvoiceLineItemExpandedRes]? = nil,
        voidedInvoiceLineItems: [InvoiceVoidedLineItemExpandedRes]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.allowedActions = allowedActions
        self.counterpartyAccounts = counterpartyAccounts
        self.counterpartyDriver = counterpartyDriver
        self.counterpartyOffChrtOrgData = counterpartyOffChrtOrgData
        self.counterpartyOrg = counterpartyOrg
        self.invoice = invoice
        self.invoiceLineItems = invoiceLineItems
        self.voidedInvoiceLineItems = voidedInvoiceLineItems
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.allowedActions = try container.decode([InvoiceExpandedResAllowedActionsItem].self, forKey: .allowedActions)
        self.counterpartyAccounts = try container.decodeIfPresent([Account1].self, forKey: .counterpartyAccounts)
        self.counterpartyDriver = try container.decodeIfPresent(Driver1.self, forKey: .counterpartyDriver)
        self.counterpartyOffChrtOrgData = try container.decodeIfPresent(OffChrtOrgData1.self, forKey: .counterpartyOffChrtOrgData)
        self.counterpartyOrg = try container.decodeIfPresent(OrgPublicData1.self, forKey: .counterpartyOrg)
        self.invoice = try container.decode(Invoice1.self, forKey: .invoice)
        self.invoiceLineItems = try container.decodeIfPresent([InvoiceLineItemExpandedRes].self, forKey: .invoiceLineItems)
        self.voidedInvoiceLineItems = try container.decodeIfPresent([InvoiceVoidedLineItemExpandedRes].self, forKey: .voidedInvoiceLineItems)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.allowedActions, forKey: .allowedActions)
        try container.encodeIfPresent(self.counterpartyAccounts, forKey: .counterpartyAccounts)
        try container.encodeIfPresent(self.counterpartyDriver, forKey: .counterpartyDriver)
        try container.encodeIfPresent(self.counterpartyOffChrtOrgData, forKey: .counterpartyOffChrtOrgData)
        try container.encodeIfPresent(self.counterpartyOrg, forKey: .counterpartyOrg)
        try container.encode(self.invoice, forKey: .invoice)
        try container.encodeIfPresent(self.invoiceLineItems, forKey: .invoiceLineItems)
        try container.encodeIfPresent(self.voidedInvoiceLineItems, forKey: .voidedInvoiceLineItems)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case allowedActions = "allowed_actions"
        case counterpartyAccounts = "counterparty_accounts"
        case counterpartyDriver = "counterparty_driver"
        case counterpartyOffChrtOrgData = "counterparty_off_chrt_org_data"
        case counterpartyOrg = "counterparty_org"
        case invoice
        case invoiceLineItems = "invoice_line_items"
        case voidedInvoiceLineItems = "voided_invoice_line_items"
    }
}