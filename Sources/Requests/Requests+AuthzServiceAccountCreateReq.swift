import Foundation

extension Requests {
    public struct AuthzServiceAccountCreateReq: Codable, Hashable, Sendable {
        public let chrtManagedRoles: [ChrtManagedRoleEnum1]?
        public let customRoleIds: [String]?
        public let displayName: String
        public let groupIds: [String]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            chrtManagedRoles: [ChrtManagedRoleEnum1]? = nil,
            customRoleIds: [String]? = nil,
            displayName: String,
            groupIds: [String]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.chrtManagedRoles = chrtManagedRoles
            self.customRoleIds = customRoleIds
            self.displayName = displayName
            self.groupIds = groupIds
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.chrtManagedRoles = try container.decodeIfPresent([ChrtManagedRoleEnum1].self, forKey: .chrtManagedRoles)
            self.customRoleIds = try container.decodeIfPresent([String].self, forKey: .customRoleIds)
            self.displayName = try container.decode(String.self, forKey: .displayName)
            self.groupIds = try container.decodeIfPresent([String].self, forKey: .groupIds)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.chrtManagedRoles, forKey: .chrtManagedRoles)
            try container.encodeIfPresent(self.customRoleIds, forKey: .customRoleIds)
            try container.encode(self.displayName, forKey: .displayName)
            try container.encodeIfPresent(self.groupIds, forKey: .groupIds)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case chrtManagedRoles = "chrt_managed_roles"
            case customRoleIds = "custom_role_ids"
            case displayName = "display_name"
            case groupIds = "group_ids"
        }
    }
}