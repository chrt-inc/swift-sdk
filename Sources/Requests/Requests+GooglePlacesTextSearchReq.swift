import Foundation

extension Requests {
    public struct GooglePlacesTextSearchReq: Codable, Hashable, Sendable {
        public let maxResults: Int?
        /// A place name with its city, or a street address, e.g. 'Brightline Medical, Irvine, CA' or '2201 Inwood Rd, Dallas, TX 75235'.
        public let query: String
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            maxResults: Int? = nil,
            query: String,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.maxResults = maxResults
            self.query = query
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.maxResults = try container.decodeIfPresent(Int.self, forKey: .maxResults)
            self.query = try container.decode(String.self, forKey: .query)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.maxResults, forKey: .maxResults)
            try container.encode(self.query, forKey: .query)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case maxResults = "max_results"
            case query
        }
    }
}