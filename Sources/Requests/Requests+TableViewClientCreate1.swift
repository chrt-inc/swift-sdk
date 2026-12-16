import Foundation

extension Requests {
    public struct TableViewClientCreate1: Codable, Hashable, Sendable {
        public let agGridColumnState: [TableViewAgGridColumnState1]?
        public let description: String?
        public let name: String
        public let queryParams: [TableViewQueryParam1]?
        public let schemaVersion: Int
        public let table: TableViewTableEnum1
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            agGridColumnState: [TableViewAgGridColumnState1]? = nil,
            description: String? = nil,
            name: String,
            queryParams: [TableViewQueryParam1]? = nil,
            schemaVersion: Int,
            table: TableViewTableEnum1,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.agGridColumnState = agGridColumnState
            self.description = description
            self.name = name
            self.queryParams = queryParams
            self.schemaVersion = schemaVersion
            self.table = table
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.agGridColumnState = try container.decodeIfPresent([TableViewAgGridColumnState1].self, forKey: .agGridColumnState)
            self.description = try container.decodeIfPresent(String.self, forKey: .description)
            self.name = try container.decode(String.self, forKey: .name)
            self.queryParams = try container.decodeIfPresent([TableViewQueryParam1].self, forKey: .queryParams)
            self.schemaVersion = try container.decode(Int.self, forKey: .schemaVersion)
            self.table = try container.decode(TableViewTableEnum1.self, forKey: .table)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.agGridColumnState, forKey: .agGridColumnState)
            try container.encodeIfPresent(self.description, forKey: .description)
            try container.encode(self.name, forKey: .name)
            try container.encodeIfPresent(self.queryParams, forKey: .queryParams)
            try container.encode(self.schemaVersion, forKey: .schemaVersion)
            try container.encode(self.table, forKey: .table)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case agGridColumnState = "ag_grid_column_state"
            case description
            case name
            case queryParams = "query_params"
            case schemaVersion = "schema_version"
            case table
        }
    }
}