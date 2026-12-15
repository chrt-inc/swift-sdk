import Foundation

public final class SavedViewsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Creates a saved view for a UI table in the caller's organization. | (SavedViewClientCreate1) -> (SavedView1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.savedViews.createV1(request: .init(
    ///         name: "name",
    ///         schemaVersion: 1,
    ///         table: .ordersForShipperOperators
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createV1(request: Requests.SavedViewClientCreate1, requestOptions: RequestOptions? = nil) async throws -> SavedView1 {
        return try await httpClient.performRequest(
            method: .post,
            path: "/orgs/saved_views/create/v1",
            body: request,
            requestOptions: requestOptions,
            responseType: SavedView1.self
        )
    }

    /// Deletes a saved view created by the caller. | () -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.savedViews.deleteV1(savedViewId: "saved_view_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func deleteV1(savedViewId: String, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/orgs/saved_views/delete/v1/\(savedViewId)",
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Lists saved views for the caller's organization with filtering, sorting, and pagination. | () -> (SavedViewListRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.savedViews.listV1(
    ///         sortBy: .name,
    ///         sortOrder: .asc,
    ///         page: 1,
    ///         pageSize: 1,
    ///         filterTable: [
    ///             .ordersForShipperOperators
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
    public func listV1(sortBy: SavedViewSortByEnum? = nil, sortOrder: SortOrderEnum? = nil, page: Int? = nil, pageSize: Int? = nil, filterTable: [SavedViewTableEnum1]? = nil, filterCreatedByUserId: String? = nil, filterLastEditedByUserId: String? = nil, filterCreatedAtTimestampGte: Date? = nil, filterCreatedAtTimestampLte: Date? = nil, filterLastEditedAtTimestampGte: Date? = nil, filterLastEditedAtTimestampLte: Date? = nil, requestOptions: RequestOptions? = nil) async throws -> SavedViewListRes {
        return try await httpClient.performRequest(
            method: .get,
            path: "/orgs/saved_views/list/v1",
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
            responseType: SavedViewListRes.self
        )
    }

    /// Updates a saved view created by the caller. | (SavedViewClientUpdate1) -> (SavedView1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.savedViews.updateV1(
    ///         savedViewId: "saved_view_id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func updateV1(savedViewId: String, request: Requests.SavedViewClientUpdate1, requestOptions: RequestOptions? = nil) async throws -> SavedView1 {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/orgs/saved_views/update/v1/\(savedViewId)",
            body: request,
            requestOptions: requestOptions,
            responseType: SavedView1.self
        )
    }

    /// Retrieves a saved view for the caller's organization. | () -> (SavedView1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.savedViews.getV1(savedViewId: "saved_view_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getV1(savedViewId: String, requestOptions: RequestOptions? = nil) async throws -> SavedView1 {
        return try await httpClient.performRequest(
            method: .get,
            path: "/orgs/saved_views/v1/\(savedViewId)",
            requestOptions: requestOptions,
            responseType: SavedView1.self
        )
    }
}