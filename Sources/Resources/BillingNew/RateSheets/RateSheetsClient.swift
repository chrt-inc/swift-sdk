import Foundation

public final class RateSheetsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Archives a rate sheet so it can no longer be chosen; orders already priced with it keep it. | () -> (RateSheet1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.billingNew.rateSheets.archiveV1(rateSheetId: "rate_sheet_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func archiveV1(rateSheetId: String, requestOptions: RequestOptions? = nil) async throws -> RateSheet1 {
        return try await httpClient.performRequest(
            method: .post,
            path: "/billing_new/rate_sheets/archive/v1/\(rateSheetId)",
            requestOptions: requestOptions,
            responseType: RateSheet1.self
        )
    }

    /// Creates a rate sheet that prices one segment type for one counterparty. | (RateSheetClientCreate1) -> (RateSheet1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.billingNew.rateSheets.createV1(request: RateSheetClientCreate1(
    ///         currencyCode: .usd,
    ///         invoiceType: .accountsReceivable,
    ///         name: "name",
    ///         rules: [
    ///             RulesItem.afterHours(
    ///                 AfterHoursChargeRule1(
    ///                     flatRate: 1.1,
    ///                     lineItemDescription: "line_item_description"
    ///                 )
    ///             )
    ///         ],
    ///         schemaVersion: 1,
    ///         taskGroupType: .chrtGroundProvider
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createV1(request: RateSheetClientCreate1, requestOptions: RequestOptions? = nil) async throws -> RateSheet1 {
        return try await httpClient.performRequest(
            method: .post,
            path: "/billing_new/rate_sheets/create/v1",
            body: request,
            requestOptions: requestOptions,
            responseType: RateSheet1.self
        )
    }

    /// Lists the caller organization's rate sheets like the plain list, with each counterparty org, off-chrt org and driver the page's sheets name, so a list can show counterparty names without a lookup per sheet. | () -> (RateSheetExpandedListRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.billingNew.rateSheets.listExpandedV1(
    ///         sortBy: .name,
    ///         sortOrder: .asc,
    ///         page: 1,
    ///         pageSize: 1,
    ///         filterRateSheetId: [
    ///             "filter_rate_sheet_id"
    ///         ],
    ///         filterInvoiceType: [
    ///             .accountsReceivable
    ///         ],
    ///         filterTaskGroupType: [
    ///             .chrtGroundProvider
    ///         ],
    ///         filterCounterpartyOrgId: "filter_counterparty_org_id",
    ///         filterCounterpartyOffChrtOrgDataId: "filter_counterparty_off_chrt_org_data_id",
    ///         filterCounterpartyDriverId: "filter_counterparty_driver_id",
    ///         filterArchived: true,
    ///         filterCreatedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
    ///         filterCreatedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter sortBy: Field to sort by
    /// - Parameter sortOrder: Sort order (asc or desc)
    /// - Parameter filterRateSheetId: Only these rate sheet IDs
    /// - Parameter filterInvoiceType: Filter by direction(s)
    /// - Parameter filterTaskGroupType: Filter by the leg type(s) the sheet prices
    /// - Parameter filterCounterpartyOrgId: Filter by on-chrt counterparty org ID
    /// - Parameter filterCounterpartyOffChrtOrgDataId: Filter by off-chrt counterparty ID
    /// - Parameter filterCounterpartyDriverId: Filter by counterparty driver ID
    /// - Parameter filterArchived: true: archived only; false: active only
    /// - Parameter filterCreatedAtTimestampGte: Filter created_at >= value
    /// - Parameter filterCreatedAtTimestampLte: Filter created_at <= value
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listExpandedV1(sortBy: RateSheetSortByEnum? = nil, sortOrder: SortOrderEnum? = nil, page: Int? = nil, pageSize: Int? = nil, filterRateSheetId: [String]? = nil, filterInvoiceType: [InvoiceTypeEnum1]? = nil, filterTaskGroupType: [TaskGroupTypeEnum1]? = nil, filterCounterpartyOrgId: String? = nil, filterCounterpartyOffChrtOrgDataId: String? = nil, filterCounterpartyDriverId: String? = nil, filterArchived: Bool? = nil, filterCreatedAtTimestampGte: Date? = nil, filterCreatedAtTimestampLte: Date? = nil, requestOptions: RequestOptions? = nil) async throws -> RateSheetExpandedListRes {
        return try await httpClient.performRequest(
            method: .get,
            path: "/billing_new/rate_sheets/expanded/list/v1",
            queryParams: [
                "sort_by": sortBy.map { .string($0.rawValue) }, 
                "sort_order": sortOrder.map { .string($0.rawValue) }, 
                "page": page.map { .int($0) }, 
                "page_size": pageSize.map { .int($0) }, 
                "filter_rate_sheet_id": filterRateSheetId.map { .stringArray($0) }, 
                "filter_invoice_type": filterInvoiceType.map { .unknown($0) }, 
                "filter_task_group_type": filterTaskGroupType.map { .unknown($0) }, 
                "filter_counterparty_org_id": filterCounterpartyOrgId.map { .string($0) }, 
                "filter_counterparty_off_chrt_org_data_id": filterCounterpartyOffChrtOrgDataId.map { .string($0) }, 
                "filter_counterparty_driver_id": filterCounterpartyDriverId.map { .string($0) }, 
                "filter_archived": filterArchived.map { .bool($0) }, 
                "filter_created_at_timestamp_gte": filterCreatedAtTimestampGte.map { .date($0) }, 
                "filter_created_at_timestamp_lte": filterCreatedAtTimestampLte.map { .date($0) }
            ],
            requestOptions: requestOptions,
            responseType: RateSheetExpandedListRes.self
        )
    }

    /// Retrieves an active or archived rate sheet owned by the caller's organization. | () -> (RateSheet1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.billingNew.rateSheets.getV1(rateSheetId: "rate_sheet_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getV1(rateSheetId: String, requestOptions: RequestOptions? = nil) async throws -> RateSheet1 {
        return try await httpClient.performRequest(
            method: .get,
            path: "/billing_new/rate_sheets/get/v1/\(rateSheetId)",
            requestOptions: requestOptions,
            responseType: RateSheet1.self
        )
    }

    /// Lists the caller organization's rate sheets with direction, leg type, counterparty (at most one), archive and date filters, sorting, and pagination. | () -> (RateSheetListRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.billingNew.rateSheets.listV1(
    ///         sortBy: .name,
    ///         sortOrder: .asc,
    ///         page: 1,
    ///         pageSize: 1,
    ///         filterRateSheetId: [
    ///             "filter_rate_sheet_id"
    ///         ],
    ///         filterInvoiceType: [
    ///             .accountsReceivable
    ///         ],
    ///         filterTaskGroupType: [
    ///             .chrtGroundProvider
    ///         ],
    ///         filterCounterpartyOrgId: "filter_counterparty_org_id",
    ///         filterCounterpartyOffChrtOrgDataId: "filter_counterparty_off_chrt_org_data_id",
    ///         filterCounterpartyDriverId: "filter_counterparty_driver_id",
    ///         filterArchived: true,
    ///         filterCreatedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
    ///         filterCreatedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter sortBy: Field to sort by
    /// - Parameter sortOrder: Sort order (asc or desc)
    /// - Parameter filterRateSheetId: Only these rate sheet IDs
    /// - Parameter filterInvoiceType: Filter by direction(s)
    /// - Parameter filterTaskGroupType: Filter by the leg type(s) the sheet prices
    /// - Parameter filterCounterpartyOrgId: Filter by on-chrt counterparty org ID
    /// - Parameter filterCounterpartyOffChrtOrgDataId: Filter by off-chrt counterparty ID
    /// - Parameter filterCounterpartyDriverId: Filter by counterparty driver ID
    /// - Parameter filterArchived: true: archived only; false: active only
    /// - Parameter filterCreatedAtTimestampGte: Filter created_at >= value
    /// - Parameter filterCreatedAtTimestampLte: Filter created_at <= value
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listV1(sortBy: RateSheetSortByEnum? = nil, sortOrder: SortOrderEnum? = nil, page: Int? = nil, pageSize: Int? = nil, filterRateSheetId: [String]? = nil, filterInvoiceType: [InvoiceTypeEnum1]? = nil, filterTaskGroupType: [TaskGroupTypeEnum1]? = nil, filterCounterpartyOrgId: String? = nil, filterCounterpartyOffChrtOrgDataId: String? = nil, filterCounterpartyDriverId: String? = nil, filterArchived: Bool? = nil, filterCreatedAtTimestampGte: Date? = nil, filterCreatedAtTimestampLte: Date? = nil, requestOptions: RequestOptions? = nil) async throws -> RateSheetListRes {
        return try await httpClient.performRequest(
            method: .get,
            path: "/billing_new/rate_sheets/list/v1",
            queryParams: [
                "sort_by": sortBy.map { .string($0.rawValue) }, 
                "sort_order": sortOrder.map { .string($0.rawValue) }, 
                "page": page.map { .int($0) }, 
                "page_size": pageSize.map { .int($0) }, 
                "filter_rate_sheet_id": filterRateSheetId.map { .stringArray($0) }, 
                "filter_invoice_type": filterInvoiceType.map { .unknown($0) }, 
                "filter_task_group_type": filterTaskGroupType.map { .unknown($0) }, 
                "filter_counterparty_org_id": filterCounterpartyOrgId.map { .string($0) }, 
                "filter_counterparty_off_chrt_org_data_id": filterCounterpartyOffChrtOrgDataId.map { .string($0) }, 
                "filter_counterparty_driver_id": filterCounterpartyDriverId.map { .string($0) }, 
                "filter_archived": filterArchived.map { .bool($0) }, 
                "filter_created_at_timestamp_gte": filterCreatedAtTimestampGte.map { .date($0) }, 
                "filter_created_at_timestamp_lte": filterCreatedAtTimestampLte.map { .date($0) }
            ],
            requestOptions: requestOptions,
            responseType: RateSheetListRes.self
        )
    }

    /// Prices one of the caller's orders with a rate sheet as written, saved or not, and returns the lines it would charge without writing anything. | (RateSheetPreviewReq) -> (RateSheetPreviewRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.billingNew.rateSheets.previewV1(request: .init(
    ///         orderId: "order_id",
    ///         rateSheet: RateSheetClientCreate1(
    ///             currencyCode: .usd,
    ///             invoiceType: .accountsReceivable,
    ///             name: "name",
    ///             rules: [
    ///                 RulesItem.afterHours(
    ///                     AfterHoursChargeRule1(
    ///                         flatRate: 1.1,
    ///                         lineItemDescription: "line_item_description"
    ///                     )
    ///                 )
    ///             ],
    ///             schemaVersion: 1,
    ///             taskGroupType: .chrtGroundProvider
    ///         )
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func previewV1(request: Requests.RateSheetPreviewReq, requestOptions: RequestOptions? = nil) async throws -> RateSheetPreviewRes {
        return try await httpClient.performRequest(
            method: .post,
            path: "/billing_new/rate_sheets/preview/v1",
            body: request,
            requestOptions: requestOptions,
            responseType: RateSheetPreviewRes.self
        )
    }

    /// Replaces an active rate sheet's fields and rules; orders priced later use the new rules. | (RateSheetUpdateReq) -> (RateSheet1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.billingNew.rateSheets.updateV1(
    ///         rateSheetId: "rate_sheet_id",
    ///         request: .init(
    ///             expectedRevision: 1,
    ///             rateSheet: RateSheetClientCreate1(
    ///                 currencyCode: .usd,
    ///                 invoiceType: .accountsReceivable,
    ///                 name: "name",
    ///                 rules: [
    ///                     RulesItem.afterHours(
    ///                         AfterHoursChargeRule1(
    ///                             flatRate: 1.1,
    ///                             lineItemDescription: "line_item_description"
    ///                         )
    ///                     )
    ///                 ],
    ///                 schemaVersion: 1,
    ///                 taskGroupType: .chrtGroundProvider
    ///             )
    ///         )
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func updateV1(rateSheetId: String, request: Requests.RateSheetUpdateReq, requestOptions: RequestOptions? = nil) async throws -> RateSheet1 {
        return try await httpClient.performRequest(
            method: .put,
            path: "/billing_new/rate_sheets/update/v1/\(rateSheetId)",
            body: request,
            requestOptions: requestOptions,
            responseType: RateSheet1.self
        )
    }

    /// Counts the caller organization's orders priced with a rate sheet and the defaults and order templates (archived ones included) that name it, so an operator knows what an edit affects and what blocks archiving it. | () -> (RateSheetUsageRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.billingNew.rateSheets.usageV1(rateSheetId: "rate_sheet_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func usageV1(rateSheetId: String, requestOptions: RequestOptions? = nil) async throws -> RateSheetUsageRes {
        return try await httpClient.performRequest(
            method: .get,
            path: "/billing_new/rate_sheets/usage/v1/\(rateSheetId)",
            requestOptions: requestOptions,
            responseType: RateSheetUsageRes.self
        )
    }
}