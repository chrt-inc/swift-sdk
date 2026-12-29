import Foundation

public final class ProviderOrdersTableViewsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Saves a provider Orders table query and column layout for the caller's organization. | (ProviderOrdersTableViewClientCreate1) -> (ProviderOrdersTableView1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.library.providerOrdersTableViews.createV1(request: .init(
    ///         name: "name",
    ///         query: OrdersForProvidersTableReq(
    ///             expand: OrderAndTaskGroupExpandedReq(
    ///
    ///             )
    ///         ),
    ///         schemaVersion: 1
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createV1(request: Requests.ProviderOrdersTableViewClientCreate1, requestOptions: RequestOptions? = nil) async throws -> ProviderOrdersTableView1 {
        return try await httpClient.performRequest(
            method: .post,
            path: "/library/provider_orders_table_views/create/v1",
            body: request,
            requestOptions: requestOptions,
            responseType: ProviderOrdersTableView1.self
        )
    }

    /// Deletes a provider Orders table view created by the caller. | () -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.library.providerOrdersTableViews.deleteV1(providerOrdersTableViewId: "provider_orders_table_view_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func deleteV1(providerOrdersTableViewId: String, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/library/provider_orders_table_views/delete/v1/\(providerOrdersTableViewId)",
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Lists provider Orders table views in the caller's organization with filtering, sorting, and pagination. | () -> (ProviderOrdersTableViewListRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.library.providerOrdersTableViews.listV1(
    ///         sortBy: .name,
    ///         sortOrder: .asc,
    ///         page: 1,
    ///         pageSize: 1,
    ///         filterCreatedByUserId: "filter_created_by_user_id",
    ///         filterLastEditedByUserId: "filter_last_edited_by_user_id",
    ///         filterCreatedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
    ///         filterCreatedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
    ///         filterLastEditedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
    ///         filterLastEditedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter sortBy: Field to sort by
    /// - Parameter sortOrder: Sort order (asc or desc)
    /// - Parameter filterCreatedByUserId: Filter by creator user ID
    /// - Parameter filterLastEditedByUserId: Filter by last editor user ID
    /// - Parameter filterCreatedAtTimestampGte: Filter created_at_timestamp >= value
    /// - Parameter filterCreatedAtTimestampLte: Filter created_at_timestamp <= value
    /// - Parameter filterLastEditedAtTimestampGte: Filter last_edited_at_timestamp >= value
    /// - Parameter filterLastEditedAtTimestampLte: Filter last_edited_at_timestamp <= value
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listV1(sortBy: ProviderOrdersTableViewSortByEnum? = nil, sortOrder: SortOrderEnum? = nil, page: Int? = nil, pageSize: Int? = nil, filterCreatedByUserId: String? = nil, filterLastEditedByUserId: String? = nil, filterCreatedAtTimestampGte: Date? = nil, filterCreatedAtTimestampLte: Date? = nil, filterLastEditedAtTimestampGte: Date? = nil, filterLastEditedAtTimestampLte: Date? = nil, requestOptions: RequestOptions? = nil) async throws -> ProviderOrdersTableViewListRes {
        return try await httpClient.performRequest(
            method: .get,
            path: "/library/provider_orders_table_views/list/v1",
            queryParams: [
                "sort_by": sortBy.map { .string($0.rawValue) }, 
                "sort_order": sortOrder.map { .string($0.rawValue) }, 
                "page": page.map { .int($0) }, 
                "page_size": pageSize.map { .int($0) }, 
                "filter_created_by_user_id": filterCreatedByUserId.map { .string($0) }, 
                "filter_last_edited_by_user_id": filterLastEditedByUserId.map { .string($0) }, 
                "filter_created_at_timestamp_gte": filterCreatedAtTimestampGte.map { .date($0) }, 
                "filter_created_at_timestamp_lte": filterCreatedAtTimestampLte.map { .date($0) }, 
                "filter_last_edited_at_timestamp_gte": filterLastEditedAtTimestampGte.map { .date($0) }, 
                "filter_last_edited_at_timestamp_lte": filterLastEditedAtTimestampLte.map { .date($0) }
            ],
            requestOptions: requestOptions,
            responseType: ProviderOrdersTableViewListRes.self
        )
    }

    /// Updates a provider Orders table view created by the caller and replaces its query when provided. | (ProviderOrdersTableViewClientUpdate1) -> (ProviderOrdersTableView1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.library.providerOrdersTableViews.updateV1(
    ///         providerOrdersTableViewId: "provider_orders_table_view_id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func updateV1(providerOrdersTableViewId: String, request: Requests.ProviderOrdersTableViewClientUpdate1, requestOptions: RequestOptions? = nil) async throws -> ProviderOrdersTableView1 {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/library/provider_orders_table_views/update/v1/\(providerOrdersTableViewId)",
            body: request,
            requestOptions: requestOptions,
            responseType: ProviderOrdersTableView1.self
        )
    }

    /// Retrieves a provider Orders table view in the caller's organization. | () -> (ProviderOrdersTableView1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.library.providerOrdersTableViews.getV1(providerOrdersTableViewId: "provider_orders_table_view_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getV1(providerOrdersTableViewId: String, requestOptions: RequestOptions? = nil) async throws -> ProviderOrdersTableView1 {
        return try await httpClient.performRequest(
            method: .get,
            path: "/library/provider_orders_table_views/v1/\(providerOrdersTableViewId)",
            requestOptions: requestOptions,
            responseType: ProviderOrdersTableView1.self
        )
    }
}