import Foundation

extension Requests {
    public struct SavedViewClientUpdate1: Codable, Hashable, Sendable {
        public let agGridColumnState: [SavedViewAgGridColumnState1]?
        public let description: String?
        public let descriptionSetToNone: Bool?
        public let name: String?
        public let queryParams: [SavedViewQueryParam1]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            agGridColumnState: [SavedViewAgGridColumnState1]? = nil,
            description: String? = nil,
            descriptionSetToNone: Bool? = nil,
            name: String? = nil,
            queryParams: [SavedViewQueryParam1]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.agGridColumnState = agGridColumnState
            self.description = description
            self.descriptionSetToNone = descriptionSetToNone
            self.name = name
            self.queryParams = queryParams
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.agGridColumnState = try container.decodeIfPresent([SavedViewAgGridColumnState1].self, forKey: .agGridColumnState)
            self.description = try container.decodeIfPresent(String.self, forKey: .description)
            self.descriptionSetToNone = try container.decodeIfPresent(Bool.self, forKey: .descriptionSetToNone)
            self.name = try container.decodeIfPresent(String.self, forKey: .name)
            self.queryParams = try container.decodeIfPresent([SavedViewQueryParam1].self, forKey: .queryParams)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.agGridColumnState, forKey: .agGridColumnState)
            try container.encodeIfPresent(self.description, forKey: .description)
            try container.encodeIfPresent(self.descriptionSetToNone, forKey: .descriptionSetToNone)
            try container.encodeIfPresent(self.name, forKey: .name)
            try container.encodeIfPresent(self.queryParams, forKey: .queryParams)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case agGridColumnState = "ag_grid_column_state"
            case description
            case descriptionSetToNone = "description__set_to_None"
            case name
            case queryParams = "query_params"
        }
    }
}