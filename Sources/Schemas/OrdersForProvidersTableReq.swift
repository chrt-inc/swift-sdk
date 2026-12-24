import Foundation

/// Every supplied field narrows the rows.
///
/// With a task location search and `task_filter`, the same visible task must
/// match both. Order reference search can't be combined with `task_filter`.
public struct OrdersForProvidersTableReq: Codable, Hashable, Sendable {
    public let expand: OrderAndTaskGroupExpandedReq
    public let filters: OrdersForProvidersFilters?
    public let page: Int?
    public let pageSize: Int?
    public let search: OrdersForProvidersSearch?
    /// Sort keys in priority order, then order ID as a tie-breaker. Omit or send an empty list to sort by staged time descending, or by best reference match first for order search (whole reference, then AWB serial, then prefix).
    public let sort: [OrdersForProvidersSort]?
    /// A visible task must match these predicates.
    public let taskFilter: OrdersForProvidersTaskFilter?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        expand: OrderAndTaskGroupExpandedReq,
        filters: OrdersForProvidersFilters? = nil,
        page: Int? = nil,
        pageSize: Int? = nil,
        search: OrdersForProvidersSearch? = nil,
        sort: [OrdersForProvidersSort]? = nil,
        taskFilter: OrdersForProvidersTaskFilter? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.expand = expand
        self.filters = filters
        self.page = page
        self.pageSize = pageSize
        self.search = search
        self.sort = sort
        self.taskFilter = taskFilter
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.expand = try container.decode(OrderAndTaskGroupExpandedReq.self, forKey: .expand)
        self.filters = try container.decodeIfPresent(OrdersForProvidersFilters.self, forKey: .filters)
        self.page = try container.decodeIfPresent(Int.self, forKey: .page)
        self.pageSize = try container.decodeIfPresent(Int.self, forKey: .pageSize)
        self.search = try container.decodeIfPresent(OrdersForProvidersSearch.self, forKey: .search)
        self.sort = try container.decodeIfPresent([OrdersForProvidersSort].self, forKey: .sort)
        self.taskFilter = try container.decodeIfPresent(OrdersForProvidersTaskFilter.self, forKey: .taskFilter)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.expand, forKey: .expand)
        try container.encodeIfPresent(self.filters, forKey: .filters)
        try container.encodeIfPresent(self.page, forKey: .page)
        try container.encodeIfPresent(self.pageSize, forKey: .pageSize)
        try container.encodeIfPresent(self.search, forKey: .search)
        try container.encodeIfPresent(self.sort, forKey: .sort)
        try container.encodeIfPresent(self.taskFilter, forKey: .taskFilter)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case expand
        case filters
        case page
        case pageSize = "page_size"
        case search
        case sort
        case taskFilter = "task_filter"
    }
}