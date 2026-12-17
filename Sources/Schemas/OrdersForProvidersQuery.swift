import Foundation

/// Complete query state, applied as a replacement rather than a patch.
public struct OrdersForProvidersQuery: Codable, Hashable, Sendable {
    public let expand: OrderAndTaskGroupExpandedReq
    public let filters: OrdersForProvidersFilters?
    public let page: OrdersForProvidersPage
    /// Searches order short IDs, off-CHRT references, and AWBs. Blank text applies no search.
    public let search: String?
    /// Sort keys in priority order, then order ID as a tie-breaker. Omit or send an empty list to sort by staged time descending.
    public let sort: [OrdersForProvidersSort]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        expand: OrderAndTaskGroupExpandedReq,
        filters: OrdersForProvidersFilters? = nil,
        page: OrdersForProvidersPage,
        search: String? = nil,
        sort: [OrdersForProvidersSort]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.expand = expand
        self.filters = filters
        self.page = page
        self.search = search
        self.sort = sort
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.expand = try container.decode(OrderAndTaskGroupExpandedReq.self, forKey: .expand)
        self.filters = try container.decodeIfPresent(OrdersForProvidersFilters.self, forKey: .filters)
        self.page = try container.decode(OrdersForProvidersPage.self, forKey: .page)
        self.search = try container.decodeIfPresent(String.self, forKey: .search)
        self.sort = try container.decodeIfPresent([OrdersForProvidersSort].self, forKey: .sort)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.expand, forKey: .expand)
        try container.encodeIfPresent(self.filters, forKey: .filters)
        try container.encode(self.page, forKey: .page)
        try container.encodeIfPresent(self.search, forKey: .search)
        try container.encodeIfPresent(self.sort, forKey: .sort)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case expand
        case filters
        case page
        case search
        case sort
    }
}