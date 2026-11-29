import Foundation

public struct OrderExpandedForShipper: Codable, Hashable, Sendable {
    /// Cedar actions the caller may take on this order, for showing or hiding controls. Set by the order detail routes; None elsewhere. The route behind each action still checks.
    public let allowedActions: [OrderExpandedForShipperAllowedActionsItem]?
    public let coordinatorOrgCompanyName: String?
    /// Must be a string starting with `@`. May only contain a-z, A-Z, 0-9, _, -. May not be longer than 30 characters.
    public let coordinatorOrgHandle: String?
    public let coordinatorShipperAccounts: [Account1]?
    public let notificationIntentsAdHoc: [NotificationIntentAdHoc1]?
    public let offChrtShipperOrgCompanyName: String?
    public let order: OrderLimitedForShipper1
    public let shipperOrgCompanyName: String?
    public let taskGroupsExpanded: [TaskGroupExpanded]?
    public let unassignedCargos: [CargoExpanded]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        allowedActions: [OrderExpandedForShipperAllowedActionsItem]? = nil,
        coordinatorOrgCompanyName: String? = nil,
        coordinatorOrgHandle: String? = nil,
        coordinatorShipperAccounts: [Account1]? = nil,
        notificationIntentsAdHoc: [NotificationIntentAdHoc1]? = nil,
        offChrtShipperOrgCompanyName: String? = nil,
        order: OrderLimitedForShipper1,
        shipperOrgCompanyName: String? = nil,
        taskGroupsExpanded: [TaskGroupExpanded]? = nil,
        unassignedCargos: [CargoExpanded]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.allowedActions = allowedActions
        self.coordinatorOrgCompanyName = coordinatorOrgCompanyName
        self.coordinatorOrgHandle = coordinatorOrgHandle
        self.coordinatorShipperAccounts = coordinatorShipperAccounts
        self.notificationIntentsAdHoc = notificationIntentsAdHoc
        self.offChrtShipperOrgCompanyName = offChrtShipperOrgCompanyName
        self.order = order
        self.shipperOrgCompanyName = shipperOrgCompanyName
        self.taskGroupsExpanded = taskGroupsExpanded
        self.unassignedCargos = unassignedCargos
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.allowedActions = try container.decodeIfPresent([OrderExpandedForShipperAllowedActionsItem].self, forKey: .allowedActions)
        self.coordinatorOrgCompanyName = try container.decodeIfPresent(String.self, forKey: .coordinatorOrgCompanyName)
        self.coordinatorOrgHandle = try container.decodeIfPresent(String.self, forKey: .coordinatorOrgHandle)
        self.coordinatorShipperAccounts = try container.decodeIfPresent([Account1].self, forKey: .coordinatorShipperAccounts)
        self.notificationIntentsAdHoc = try container.decodeIfPresent([NotificationIntentAdHoc1].self, forKey: .notificationIntentsAdHoc)
        self.offChrtShipperOrgCompanyName = try container.decodeIfPresent(String.self, forKey: .offChrtShipperOrgCompanyName)
        self.order = try container.decode(OrderLimitedForShipper1.self, forKey: .order)
        self.shipperOrgCompanyName = try container.decodeIfPresent(String.self, forKey: .shipperOrgCompanyName)
        self.taskGroupsExpanded = try container.decodeIfPresent([TaskGroupExpanded].self, forKey: .taskGroupsExpanded)
        self.unassignedCargos = try container.decodeIfPresent([CargoExpanded].self, forKey: .unassignedCargos)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.allowedActions, forKey: .allowedActions)
        try container.encodeIfPresent(self.coordinatorOrgCompanyName, forKey: .coordinatorOrgCompanyName)
        try container.encodeIfPresent(self.coordinatorOrgHandle, forKey: .coordinatorOrgHandle)
        try container.encodeIfPresent(self.coordinatorShipperAccounts, forKey: .coordinatorShipperAccounts)
        try container.encodeIfPresent(self.notificationIntentsAdHoc, forKey: .notificationIntentsAdHoc)
        try container.encodeIfPresent(self.offChrtShipperOrgCompanyName, forKey: .offChrtShipperOrgCompanyName)
        try container.encode(self.order, forKey: .order)
        try container.encodeIfPresent(self.shipperOrgCompanyName, forKey: .shipperOrgCompanyName)
        try container.encodeIfPresent(self.taskGroupsExpanded, forKey: .taskGroupsExpanded)
        try container.encodeIfPresent(self.unassignedCargos, forKey: .unassignedCargos)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case allowedActions = "allowed_actions"
        case coordinatorOrgCompanyName = "coordinator_org_company_name"
        case coordinatorOrgHandle = "coordinator_org_handle"
        case coordinatorShipperAccounts = "coordinator_shipper_accounts"
        case notificationIntentsAdHoc = "notification_intents_ad_hoc"
        case offChrtShipperOrgCompanyName = "off_chrt_shipper_org_company_name"
        case order
        case shipperOrgCompanyName = "shipper_org_company_name"
        case taskGroupsExpanded = "task_groups_expanded"
        case unassignedCargos = "unassigned_cargos"
    }
}