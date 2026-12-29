import Foundation

extension Requests {
    public struct ProviderOrdersTableViewClientCreate1: Codable, Hashable, Sendable {
        public let agGridColumnState: [TableViewAgGridColumnState1]?
        public let description: String?
        public let name: String
        public let query: OrdersForProvidersTableReq
        public let schemaVersion: Int
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            agGridColumnState: [TableViewAgGridColumnState1]? = nil,
            description: String? = nil,
            name: String,
            query: OrdersForProvidersTableReq,
            schemaVersion: Int,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.agGridColumnState = agGridColumnState
            self.description = description
            self.name = name
            self.query = query
            self.schemaVersion = schemaVersion
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.agGridColumnState = try container.decodeIfPresent([TableViewAgGridColumnState1].self, forKey: .agGridColumnState)
            self.description = try container.decodeIfPresent(String.self, forKey: .description)
            self.name = try container.decode(String.self, forKey: .name)
            self.query = try container.decode(OrdersForProvidersTableReq.self, forKey: .query)
            self.schemaVersion = try container.decode(Int.self, forKey: .schemaVersion)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.agGridColumnState, forKey: .agGridColumnState)
            try container.encodeIfPresent(self.description, forKey: .description)
            try container.encode(self.name, forKey: .name)
            try container.encode(self.query, forKey: .query)
            try container.encode(self.schemaVersion, forKey: .schemaVersion)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case agGridColumnState = "ag_grid_column_state"
            case description
            case name
            case query
            case schemaVersion = "schema_version"
        }
    }
}