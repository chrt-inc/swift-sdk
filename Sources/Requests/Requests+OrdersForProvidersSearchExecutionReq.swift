import Foundation

extension Requests {
    public struct OrdersForProvidersSearchExecutionReq: Codable, Hashable, Sendable {
        public let expand: OrderAndTaskGroupExpandedReq
        public let filters: OrdersForProvidersFilters?
        public let page: OrdersForProvidersPage
        /// Searches order short IDs, off-CHRT references, AWBs, visible labels, and shipper names. Does not search stop names or addresses.
        public let search: String
        /// Sort keys in priority order, then order ID as a tie-breaker. Omit or send an empty list to sort by staged time descending.
        public let sort: [OrdersForProvidersSort]?
        /// Execution only. Omit or send null to use the request's time filters. An object replaces all time filters; send {} to clear them.
        public let timeOverrides: OrdersForProvidersOrderTimeOverrides?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            expand: OrderAndTaskGroupExpandedReq,
            filters: OrdersForProvidersFilters? = nil,
            page: OrdersForProvidersPage,
            search: String,
            sort: [OrdersForProvidersSort]? = nil,
            timeOverrides: OrdersForProvidersOrderTimeOverrides? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.expand = expand
            self.filters = filters
            self.page = page
            self.search = search
            self.sort = sort
            self.timeOverrides = timeOverrides
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.expand = try container.decode(OrderAndTaskGroupExpandedReq.self, forKey: .expand)
            self.filters = try container.decodeIfPresent(OrdersForProvidersFilters.self, forKey: .filters)
            self.page = try container.decode(OrdersForProvidersPage.self, forKey: .page)
            self.search = try container.decode(String.self, forKey: .search)
            self.sort = try container.decodeIfPresent([OrdersForProvidersSort].self, forKey: .sort)
            self.timeOverrides = try container.decodeIfPresent(OrdersForProvidersOrderTimeOverrides.self, forKey: .timeOverrides)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.expand, forKey: .expand)
            try container.encodeIfPresent(self.filters, forKey: .filters)
            try container.encode(self.page, forKey: .page)
            try container.encode(self.search, forKey: .search)
            try container.encodeIfPresent(self.sort, forKey: .sort)
            try container.encodeIfPresent(self.timeOverrides, forKey: .timeOverrides)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case expand
            case filters
            case page
            case search
            case sort
            case timeOverrides = "time_overrides"
        }
    }
}