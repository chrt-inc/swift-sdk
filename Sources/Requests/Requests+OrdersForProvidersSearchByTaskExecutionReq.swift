import Foundation

extension Requests {
    public struct OrdersForProvidersSearchByTaskExecutionReq: Codable, Hashable, Sendable {
        public let expand: OrderAndTaskGroupExpandedReq
        public let filters: OrdersForProvidersFilters?
        public let page: OrdersForProvidersPage
        /// Searches the task's stop name and address.
        public let search: String
        /// Sort keys in priority order, then order ID as a tie-breaker. Omit or send an empty list to sort by staged time descending.
        public let sort: [OrdersForProvidersSort]?
        /// If supplied, the same visible task must match the text and these predicates.
        public let taskFilter: OrdersForProvidersTaskFilter?
        /// Execution only. Omit or send null to use the request's time filters. An object replaces all time filters; send {} to clear them.
        public let timeOverrides: OrdersForProvidersExecutionTimes?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            expand: OrderAndTaskGroupExpandedReq,
            filters: OrdersForProvidersFilters? = nil,
            page: OrdersForProvidersPage,
            search: String,
            sort: [OrdersForProvidersSort]? = nil,
            taskFilter: OrdersForProvidersTaskFilter? = nil,
            timeOverrides: OrdersForProvidersExecutionTimes? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.expand = expand
            self.filters = filters
            self.page = page
            self.search = search
            self.sort = sort
            self.taskFilter = taskFilter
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
            self.taskFilter = try container.decodeIfPresent(OrdersForProvidersTaskFilter.self, forKey: .taskFilter)
            self.timeOverrides = try container.decodeIfPresent(OrdersForProvidersExecutionTimes.self, forKey: .timeOverrides)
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
            try container.encodeIfPresent(self.taskFilter, forKey: .taskFilter)
            try container.encodeIfPresent(self.timeOverrides, forKey: .timeOverrides)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case expand
            case filters
            case page
            case search
            case sort
            case taskFilter = "task_filter"
            case timeOverrides = "time_overrides"
        }
    }
}