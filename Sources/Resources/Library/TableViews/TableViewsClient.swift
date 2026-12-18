import Foundation

public final class TableViewsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Saves a provider orders query and column layout for the caller's organization. | (TableViewClientCreate1) -> (TableView1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.library.tableViews.createV1(request: .init(
    ///         name: "name",
    ///         query: OrdersForProvidersQuery.shippingOrdersExpandedListByTaskForProviderOperatorsV1(
    ///             OrdersForProvidersListByTaskQuery(
    ///                 request: OrdersForProvidersListByTaskReq(
    ///                     expand: OrderAndTaskGroupExpandedReq(
    ///
    ///                     ),
    ///                     page: OrdersForProvidersPage(
    ///
    ///                     ),
    ///                     taskFilter: OrdersForProvidersTaskFilter(
    ///
    ///                     )
    ///                 )
    ///             )
    ///         ),
    ///         schemaVersion: 1,
    ///         table: .ordersForProviderOperators
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createV1(request: Requests.TableViewClientCreate1, requestOptions: RequestOptions? = nil) async throws -> TableView1 {
        return try await httpClient.performRequest(
            method: .post,
            path: "/library/table_views/create/v1",
            body: request,
            requestOptions: requestOptions,
            responseType: TableView1.self
        )
    }

    /// Deletes a table view created by the caller. | () -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.library.tableViews.deleteV1(tableViewId: "table_view_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func deleteV1(tableViewId: String, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/library/table_views/delete/v1/\(tableViewId)",
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Lists table views for the caller's organization with filtering, sorting, and pagination. | () -> (TableViewListRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.library.tableViews.listV1(
    ///         sortBy: .name,
    ///         sortOrder: .asc,
    ///         page: 1,
    ///         pageSize: 1,
    ///         filterTable: [
    ///             .ordersForProviderOperators
    ///         ],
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
    /// - Parameter filterTable: Filter by target UI table(s)
    /// - Parameter filterCreatedByUserId: Filter by creator user ID
    /// - Parameter filterLastEditedByUserId: Filter by last editor user ID
    /// - Parameter filterCreatedAtTimestampGte: Filter created_at_timestamp >= value
    /// - Parameter filterCreatedAtTimestampLte: Filter created_at_timestamp <= value
    /// - Parameter filterLastEditedAtTimestampGte: Filter last_edited_at_timestamp >= value
    /// - Parameter filterLastEditedAtTimestampLte: Filter last_edited_at_timestamp <= value
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listV1(sortBy: TableViewSortByEnum? = nil, sortOrder: SortOrderEnum? = nil, page: Int? = nil, pageSize: Int? = nil, filterTable: [TableViewTableEnum1]? = nil, filterCreatedByUserId: String? = nil, filterLastEditedByUserId: String? = nil, filterCreatedAtTimestampGte: Date? = nil, filterCreatedAtTimestampLte: Date? = nil, filterLastEditedAtTimestampGte: Date? = nil, filterLastEditedAtTimestampLte: Date? = nil, requestOptions: RequestOptions? = nil) async throws -> TableViewListRes {
        return try await httpClient.performRequest(
            method: .get,
            path: "/library/table_views/list/v1",
            queryParams: [
                "sort_by": sortBy.map { .string($0.rawValue) }, 
                "sort_order": sortOrder.map { .string($0.rawValue) }, 
                "page": page.map { .int($0) }, 
                "page_size": pageSize.map { .int($0) }, 
                "filter_table": filterTable.map { .unknown($0) }, 
                "filter_created_by_user_id": filterCreatedByUserId.map { .string($0) }, 
                "filter_last_edited_by_user_id": filterLastEditedByUserId.map { .string($0) }, 
                "filter_created_at_timestamp_gte": filterCreatedAtTimestampGte.map { .date($0) }, 
                "filter_created_at_timestamp_lte": filterCreatedAtTimestampLte.map { .date($0) }, 
                "filter_last_edited_at_timestamp_gte": filterLastEditedAtTimestampGte.map { .date($0) }, 
                "filter_last_edited_at_timestamp_lte": filterLastEditedAtTimestampLte.map { .date($0) }
            ],
            requestOptions: requestOptions,
            responseType: TableViewListRes.self
        )
    }

    /// Updates a table view created by the caller and replaces its query when provided. | (TableViewClientUpdate1) -> (TableView1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.library.tableViews.updateV1(
    ///         tableViewId: "table_view_id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func updateV1(tableViewId: String, request: Requests.TableViewClientUpdate1, requestOptions: RequestOptions? = nil) async throws -> TableView1 {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/library/table_views/update/v1/\(tableViewId)",
            body: request,
            requestOptions: requestOptions,
            responseType: TableView1.self
        )
    }

    /// Retrieves a table view for the caller's organization, optionally requiring it to match a UI table. | () -> (TableView1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.library.tableViews.getV1(
    ///         tableViewId: "table_view_id",
    ///         table: .ordersForProviderOperators
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter table: Expected UI table for the table view; returns 404 on mismatch
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getV1(tableViewId: String, table: TableViewTableEnum1? = nil, requestOptions: RequestOptions? = nil) async throws -> TableView1 {
        return try await httpClient.performRequest(
            method: .get,
            path: "/library/table_views/v1/\(tableViewId)",
            queryParams: [
                "table": table.map { .unknown($0) }
            ],
            requestOptions: requestOptions,
            responseType: TableView1.self
        )
    }
}