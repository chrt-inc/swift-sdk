import Foundation

extension Requests {
    public struct TableQueryPreflightReq: Codable, Hashable, Sendable {
        public let currentQuery: OrdersForProvidersTableReq
        public let prompt: String
        /// IANA time zone name (e.g. `America/New_York`).
        public let timeZone: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            currentQuery: OrdersForProvidersTableReq,
            prompt: String,
            timeZone: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.currentQuery = currentQuery
            self.prompt = prompt
            self.timeZone = timeZone
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.currentQuery = try container.decode(OrdersForProvidersTableReq.self, forKey: .currentQuery)
            self.prompt = try container.decode(String.self, forKey: .prompt)
            self.timeZone = try container.decodeIfPresent(String.self, forKey: .timeZone)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.currentQuery, forKey: .currentQuery)
            try container.encode(self.prompt, forKey: .prompt)
            try container.encodeIfPresent(self.timeZone, forKey: .timeZone)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case currentQuery = "current_query"
            case prompt
            case timeZone = "time_zone"
        }
    }
}