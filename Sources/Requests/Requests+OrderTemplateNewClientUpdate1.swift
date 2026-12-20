import Foundation

extension Requests {
    public struct OrderTemplateNewClientUpdate1: Codable, Hashable, Sendable {
        public let coordinatorAssignedUserIds: [String]?
        public let coordinatorDepartmentIds: [String]?
        public let coordinatorLabels: [String]?
        /// Must be a string starting with `org_`
        public let coordinatorOrgId: String?
        public let coordinatorOrgIdSetToNone: Bool?
        public let coordinatorShipperAccountId: String?
        public let coordinatorShipperAccountIdSetToNone: Bool?
        public let description: String?
        public let descriptionSetToNone: Bool?
        public let enabledSurchargeTypes: [OrderBillingSurchargeTypeEnum1]?
        public let name: String?
        public let notificationIntentsAdHoc: [OrderTemplateNewNotificationIntentAdHoc1]?
        /// Must be a URL-safe string of 1-64 characters. Allowed characters: A-Z, a-z, 0-9, '.', '_', '~', '-' (RFC 3986 unreserved).
        public let offChrtReferenceId: String?
        public let offChrtReferenceIdSetToNone: Bool?
        public let offChrtShipperOrgDataId: String?
        public let offChrtShipperOrgDataIdSetToNone: Bool?
        public let serviceLine: ServiceLineEnum?
        /// Must be a string starting with `org_`
        public let shipperOrgId: String?
        public let shipperOrgIdSetToNone: Bool?
        public let taskListsToApplyAtOrderCreation: [TaskListToApplyToOrder1]?
        public let taskListsToApplyAtOrderStaging: [TaskListToApplyToOrder1]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            coordinatorAssignedUserIds: [String]? = nil,
            coordinatorDepartmentIds: [String]? = nil,
            coordinatorLabels: [String]? = nil,
            coordinatorOrgId: String? = nil,
            coordinatorOrgIdSetToNone: Bool? = nil,
            coordinatorShipperAccountId: String? = nil,
            coordinatorShipperAccountIdSetToNone: Bool? = nil,
            description: String? = nil,
            descriptionSetToNone: Bool? = nil,
            enabledSurchargeTypes: [OrderBillingSurchargeTypeEnum1]? = nil,
            name: String? = nil,
            notificationIntentsAdHoc: [OrderTemplateNewNotificationIntentAdHoc1]? = nil,
            offChrtReferenceId: String? = nil,
            offChrtReferenceIdSetToNone: Bool? = nil,
            offChrtShipperOrgDataId: String? = nil,
            offChrtShipperOrgDataIdSetToNone: Bool? = nil,
            serviceLine: ServiceLineEnum? = nil,
            shipperOrgId: String? = nil,
            shipperOrgIdSetToNone: Bool? = nil,
            taskListsToApplyAtOrderCreation: [TaskListToApplyToOrder1]? = nil,
            taskListsToApplyAtOrderStaging: [TaskListToApplyToOrder1]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.coordinatorAssignedUserIds = coordinatorAssignedUserIds
            self.coordinatorDepartmentIds = coordinatorDepartmentIds
            self.coordinatorLabels = coordinatorLabels
            self.coordinatorOrgId = coordinatorOrgId
            self.coordinatorOrgIdSetToNone = coordinatorOrgIdSetToNone
            self.coordinatorShipperAccountId = coordinatorShipperAccountId
            self.coordinatorShipperAccountIdSetToNone = coordinatorShipperAccountIdSetToNone
            self.description = description
            self.descriptionSetToNone = descriptionSetToNone
            self.enabledSurchargeTypes = enabledSurchargeTypes
            self.name = name
            self.notificationIntentsAdHoc = notificationIntentsAdHoc
            self.offChrtReferenceId = offChrtReferenceId
            self.offChrtReferenceIdSetToNone = offChrtReferenceIdSetToNone
            self.offChrtShipperOrgDataId = offChrtShipperOrgDataId
            self.offChrtShipperOrgDataIdSetToNone = offChrtShipperOrgDataIdSetToNone
            self.serviceLine = serviceLine
            self.shipperOrgId = shipperOrgId
            self.shipperOrgIdSetToNone = shipperOrgIdSetToNone
            self.taskListsToApplyAtOrderCreation = taskListsToApplyAtOrderCreation
            self.taskListsToApplyAtOrderStaging = taskListsToApplyAtOrderStaging
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.coordinatorAssignedUserIds = try container.decodeIfPresent([String].self, forKey: .coordinatorAssignedUserIds)
            self.coordinatorDepartmentIds = try container.decodeIfPresent([String].self, forKey: .coordinatorDepartmentIds)
            self.coordinatorLabels = try container.decodeIfPresent([String].self, forKey: .coordinatorLabels)
            self.coordinatorOrgId = try container.decodeIfPresent(String.self, forKey: .coordinatorOrgId)
            self.coordinatorOrgIdSetToNone = try container.decodeIfPresent(Bool.self, forKey: .coordinatorOrgIdSetToNone)
            self.coordinatorShipperAccountId = try container.decodeIfPresent(String.self, forKey: .coordinatorShipperAccountId)
            self.coordinatorShipperAccountIdSetToNone = try container.decodeIfPresent(Bool.self, forKey: .coordinatorShipperAccountIdSetToNone)
            self.description = try container.decodeIfPresent(String.self, forKey: .description)
            self.descriptionSetToNone = try container.decodeIfPresent(Bool.self, forKey: .descriptionSetToNone)
            self.enabledSurchargeTypes = try container.decodeIfPresent([OrderBillingSurchargeTypeEnum1].self, forKey: .enabledSurchargeTypes)
            self.name = try container.decodeIfPresent(String.self, forKey: .name)
            self.notificationIntentsAdHoc = try container.decodeIfPresent([OrderTemplateNewNotificationIntentAdHoc1].self, forKey: .notificationIntentsAdHoc)
            self.offChrtReferenceId = try container.decodeIfPresent(String.self, forKey: .offChrtReferenceId)
            self.offChrtReferenceIdSetToNone = try container.decodeIfPresent(Bool.self, forKey: .offChrtReferenceIdSetToNone)
            self.offChrtShipperOrgDataId = try container.decodeIfPresent(String.self, forKey: .offChrtShipperOrgDataId)
            self.offChrtShipperOrgDataIdSetToNone = try container.decodeIfPresent(Bool.self, forKey: .offChrtShipperOrgDataIdSetToNone)
            self.serviceLine = try container.decodeIfPresent(ServiceLineEnum.self, forKey: .serviceLine)
            self.shipperOrgId = try container.decodeIfPresent(String.self, forKey: .shipperOrgId)
            self.shipperOrgIdSetToNone = try container.decodeIfPresent(Bool.self, forKey: .shipperOrgIdSetToNone)
            self.taskListsToApplyAtOrderCreation = try container.decodeIfPresent([TaskListToApplyToOrder1].self, forKey: .taskListsToApplyAtOrderCreation)
            self.taskListsToApplyAtOrderStaging = try container.decodeIfPresent([TaskListToApplyToOrder1].self, forKey: .taskListsToApplyAtOrderStaging)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.coordinatorAssignedUserIds, forKey: .coordinatorAssignedUserIds)
            try container.encodeIfPresent(self.coordinatorDepartmentIds, forKey: .coordinatorDepartmentIds)
            try container.encodeIfPresent(self.coordinatorLabels, forKey: .coordinatorLabels)
            try container.encodeIfPresent(self.coordinatorOrgId, forKey: .coordinatorOrgId)
            try container.encodeIfPresent(self.coordinatorOrgIdSetToNone, forKey: .coordinatorOrgIdSetToNone)
            try container.encodeIfPresent(self.coordinatorShipperAccountId, forKey: .coordinatorShipperAccountId)
            try container.encodeIfPresent(self.coordinatorShipperAccountIdSetToNone, forKey: .coordinatorShipperAccountIdSetToNone)
            try container.encodeIfPresent(self.description, forKey: .description)
            try container.encodeIfPresent(self.descriptionSetToNone, forKey: .descriptionSetToNone)
            try container.encodeIfPresent(self.enabledSurchargeTypes, forKey: .enabledSurchargeTypes)
            try container.encodeIfPresent(self.name, forKey: .name)
            try container.encodeIfPresent(self.notificationIntentsAdHoc, forKey: .notificationIntentsAdHoc)
            try container.encodeIfPresent(self.offChrtReferenceId, forKey: .offChrtReferenceId)
            try container.encodeIfPresent(self.offChrtReferenceIdSetToNone, forKey: .offChrtReferenceIdSetToNone)
            try container.encodeIfPresent(self.offChrtShipperOrgDataId, forKey: .offChrtShipperOrgDataId)
            try container.encodeIfPresent(self.offChrtShipperOrgDataIdSetToNone, forKey: .offChrtShipperOrgDataIdSetToNone)
            try container.encodeIfPresent(self.serviceLine, forKey: .serviceLine)
            try container.encodeIfPresent(self.shipperOrgId, forKey: .shipperOrgId)
            try container.encodeIfPresent(self.shipperOrgIdSetToNone, forKey: .shipperOrgIdSetToNone)
            try container.encodeIfPresent(self.taskListsToApplyAtOrderCreation, forKey: .taskListsToApplyAtOrderCreation)
            try container.encodeIfPresent(self.taskListsToApplyAtOrderStaging, forKey: .taskListsToApplyAtOrderStaging)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case coordinatorAssignedUserIds = "coordinator_assigned_user_ids"
            case coordinatorDepartmentIds = "coordinator_department_ids"
            case coordinatorLabels = "coordinator_labels"
            case coordinatorOrgId = "coordinator_org_id"
            case coordinatorOrgIdSetToNone = "coordinator_org_id__set_to_None"
            case coordinatorShipperAccountId = "coordinator_shipper_account_id"
            case coordinatorShipperAccountIdSetToNone = "coordinator_shipper_account_id__set_to_None"
            case description
            case descriptionSetToNone = "description__set_to_None"
            case enabledSurchargeTypes = "enabled_surcharge_types"
            case name
            case notificationIntentsAdHoc = "notification_intents_ad_hoc"
            case offChrtReferenceId = "off_chrt_reference_id"
            case offChrtReferenceIdSetToNone = "off_chrt_reference_id__set_to_None"
            case offChrtShipperOrgDataId = "off_chrt_shipper_org_data_id"
            case offChrtShipperOrgDataIdSetToNone = "off_chrt_shipper_org_data_id__set_to_None"
            case serviceLine = "service_line"
            case shipperOrgId = "shipper_org_id"
            case shipperOrgIdSetToNone = "shipper_org_id__set_to_None"
            case taskListsToApplyAtOrderCreation = "task_lists_to_apply_at_order_creation"
            case taskListsToApplyAtOrderStaging = "task_lists_to_apply_at_order_staging"
        }
    }
}