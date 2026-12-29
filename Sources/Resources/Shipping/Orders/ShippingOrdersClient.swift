import Foundation

public final class ShippingOrdersClient: Sendable {
    public let cargo: CargoClient
    public let drafts: DraftsClient
    public let expanded: ExpandedClient
    public let orderEvents: OrderEventsClient
    public let task: TaskClient
    public let taskArtifact: TaskArtifactClient
    public let taskGroup: TaskGroupClient
    public let utils: OrdersUtilsClient
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.cargo = CargoClient(config: config)
        self.drafts = DraftsClient(config: config)
        self.expanded = ExpandedClient(config: config)
        self.orderEvents = OrderEventsClient(config: config)
        self.task = TaskClient(config: config)
        self.taskArtifact = TaskArtifactClient(config: config)
        self.taskGroup = TaskGroupClient(config: config)
        self.utils = OrdersUtilsClient(config: config)
        self.httpClient = HTTPClient(config: config)
    }

    /// Adds operator(s) to the caller's assignees on the order. Coordinator writes coordinator_assigned_user_ids; executor writes executor_assigned_user_ids on matching task_group_details. | (OrdersAssignReq) -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.assignV1(
    ///         orderId: "order_id",
    ///         request: .init(operatorUserIds: [
    ///             "operator_user_ids"
    ///         ])
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func assignV1(orderId: String, request: Requests.OrdersAssignReq, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/shipping/orders/assign/v1/\(orderId)",
            body: request,
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Cancels an order and non-terminal child entities in a transaction. | () -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.cancelV1(orderId: "order_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func cancelV1(orderId: String, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .put,
            path: "/shipping/orders/cancel/v1/\(orderId)",
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Cancels multiple orders and their non-terminal child entities in a transaction. | (OrdersCancelManyReq) -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.cancelManyV1(request: .init(orderIds: [
    ///         "order_ids"
    ///     ]))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func cancelManyV1(request: Requests.OrdersCancelManyReq, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .put,
            path: "/shipping/orders/cancel_many/v1",
            body: request,
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Adds or updates a coordinator task list to apply when the draft is staged. | (UTCDatetime | None) -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.addCoordinatorTaskListToApplyAtOrderStagingV1(
    ///         orderId: "order_id",
    ///         taskListId: "task_list_id",
    ///         departmentId: "department_id",
    ///         entryTag: "entry_tag",
    ///         request: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter entryTag: Context tag for the generated tasks
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func addCoordinatorTaskListToApplyAtOrderStagingV1(orderId: String, taskListId: String, departmentId: String? = nil, entryTag: String? = nil, request: Date? = nil, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .post,
            path: "/shipping/orders/coordinator_task_lists_to_apply_at_order_staging/add/v1/\(orderId)/\(taskListId)",
            queryParams: [
                "department_id": departmentId.map { .string($0) }, 
                "entry_tag": entryTag.map { .string($0) }
            ],
            body: request,
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Removes a coordinator task list pending application at draft staging. | () -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.removeCoordinatorTaskListToApplyAtOrderStagingV1(
    ///         orderId: "order_id",
    ///         taskListId: "task_list_id"
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func removeCoordinatorTaskListToApplyAtOrderStagingV1(orderId: String, taskListId: String, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .post,
            path: "/shipping/orders/coordinator_task_lists_to_apply_at_order_staging/remove/v1/\(orderId)/\(taskListId)",
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Hard-deletes a draft order and all dependent entities. | () -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.deleteDraftV1(orderId: "order_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func deleteDraftV1(orderId: String, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/shipping/orders/delete_draft/v1/\(orderId)",
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Hard-deletes multiple draft orders and all dependent entities. | (OrdersDeleteManyDraftsReq) -> (OrdersDeleteManyDraftsRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.deleteManyDraftsV1(request: .init(orderIds: [
    ///         "order_ids"
    ///     ]))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func deleteManyDraftsV1(request: Requests.OrdersDeleteManyDraftsReq, requestOptions: RequestOptions? = nil) async throws -> OrdersDeleteManyDraftsRes {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/shipping/orders/delete_many_drafts/v1",
            body: request,
            requestOptions: requestOptions,
            responseType: OrdersDeleteManyDraftsRes.self
        )
    }

    /// Counts the caller's visible provider orders per value of each string-valued Orders table filter, most common first. Counts ignore filters; show them only while no filter is applied. | () -> (OrdersFacetsListRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.facetsListV1()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func facetsListV1(requestOptions: RequestOptions? = nil) async throws -> OrdersFacetsListRes {
        return try await httpClient.performRequest(
            method: .get,
            path: "/shipping/orders/facets/list/v1",
            requestOptions: requestOptions,
            responseType: OrdersFacetsListRes.self
        )
    }

    /// Evaluates a persisted order and returns non-blocking staging and advisory feedback. | () -> (OrderFeedbackRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.getFeedbackV1(orderId: "order_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getFeedbackV1(orderId: String, requestOptions: RequestOptions? = nil) async throws -> OrderFeedbackRes {
        return try await httpClient.performRequest(
            method: .get,
            path: "/shipping/orders/feedback/v1/\(orderId)",
            requestOptions: requestOptions,
            responseType: OrderFeedbackRes.self
        )
    }

    /// Finds visible orders whose short ID, off-CHRT reference ID, AWB number, or task or task group short ID equals or starts with the query (3+ characters), ignoring case and punctuation; an AWB serial without the airline prefix also matches. An executor matches only task IDs on its own task groups. Whole references rank first. | () -> (OrdersSearchRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.searchV1(
    ///         query: "query",
    ///         limit: 1
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter query: Order reference, whole or its start
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func searchV1(query: String, limit: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> OrdersSearchRes {
        return try await httpClient.performRequest(
            method: .get,
            path: "/shipping/orders/search/v1",
            queryParams: [
                "query": .string(query), 
                "limit": limit.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: OrdersSearchRes.self
        )
    }

    /// Validates a draft order and stages all related entities in a transaction. | () -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.stageV1(orderId: "order_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func stageV1(orderId: String, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/shipping/orders/stage/v1/\(orderId)",
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Returns the coordinator's account-level default department for the order's shipper. | () -> (PydanticObjectId | None)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.getSuggestedDepartmentV1(orderId: "order_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getSuggestedDepartmentV1(orderId: String, requestOptions: RequestOptions? = nil) async throws -> String? {
        return try await httpClient.performRequest(
            method: .get,
            path: "/shipping/orders/suggested_department/v1/\(orderId)",
            requestOptions: requestOptions,
            responseType: String?.self
        )
    }

    /// Suggests provider Orders table filters for typed text: orders by reference (including task and task group short IDs), a reference prefix, labels, a flight number, and visible stops by name or address, at most five per group. | () -> (OrdersTableSuggestRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.tableSuggestV1(query: "query")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func tableSuggestV1(query: String, requestOptions: RequestOptions? = nil) async throws -> OrdersTableSuggestRes {
        return try await httpClient.performRequest(
            method: .get,
            path: "/shipping/orders/table/suggest/v1",
            queryParams: [
                "query": .string(query)
            ],
            requestOptions: requestOptions,
            responseType: OrdersTableSuggestRes.self
        )
    }

    /// Sets task-group ordering on an order ensuring terminal task groups precede non-terminal task groups. | (OrdersTaskGroupOrderingReq) -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.taskGroupOrderingV1(
    ///         orderId: "order_id",
    ///         request: .init(taskGroupIds: [
    ///             "task_group_ids"
    ///         ])
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func taskGroupOrderingV1(orderId: String, request: Requests.OrdersTaskGroupOrderingReq, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .put,
            path: "/shipping/orders/task_group_ordering/v1/\(orderId)",
            body: request,
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Removes operator(s) from the caller's assignees on the order. Coordinator writes coordinator_assigned_user_ids; executor writes executor_assigned_user_ids on matching task_group_details. | (OrdersUnassignReq) -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.unassignV1(
    ///         orderId: "order_id",
    ///         request: .init(operatorUserIds: [
    ///             "operator_user_ids"
    ///         ])
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func unassignV1(orderId: String, request: Requests.OrdersUnassignReq, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/shipping/orders/unassign/v1/\(orderId)",
            body: request,
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Reopens a cancelled order, restaging every cancelled task group, task, task artifact, operations task, and cargo on it regardless of when each was cancelled, then re-deriving order, cargo, and driver status from the surviving work. | () -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.undoCancelV1(orderId: "order_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func undoCancelV1(orderId: String, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .put,
            path: "/shipping/orders/undo_cancel/v1/\(orderId)",
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Replaces department_ids for the caller's role on the order. Coordinator writes coordinator_department_ids; executor writes executor_department_ids on matching task_group_details rows. | (OrdersUpdateDepartmentsReq) -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.updateDepartmentsV1(
    ///         orderId: "order_id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func updateDepartmentsV1(orderId: String, request: Requests.OrdersUpdateDepartmentsReq, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/shipping/orders/update_departments/v1/\(orderId)",
            body: request,
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Updates service-line and organization assignments on a draft order. | (OrdersUpdateDraftReq) -> (OrdersUpdateDraftRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.updateDraftV1(
    ///         orderId: "order_id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func updateDraftV1(orderId: String, request: Requests.OrdersUpdateDraftReq, requestOptions: RequestOptions? = nil) async throws -> OrdersUpdateDraftRes {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/shipping/orders/update_draft/v1/\(orderId)",
            body: request,
            requestOptions: requestOptions,
            responseType: OrdersUpdateDraftRes.self
        )
    }

    /// Replaces labels for the caller's role on the order. Coordinator writes coordinator_labels; executor writes executor_labels on matching task_group_details rows. | (OrdersUpdateLabelsReq) -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.updateLabelsV1(
    ///         orderId: "order_id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func updateLabelsV1(orderId: String, request: Requests.OrdersUpdateLabelsReq, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/shipping/orders/update_labels/v1/\(orderId)",
            body: request,
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Updates off_chrt_reference_id on an order. Drafts require the creating org's operator; operational orders require the order creator org's operator. | (OrdersUpdateOffChrtReferenceIdReq) -> (OrdersUpdateOffChrtReferenceIdRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.updateOffChrtReferenceIdV1(
    ///         orderId: "order_id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func updateOffChrtReferenceIdV1(orderId: String, request: Requests.OrdersUpdateOffChrtReferenceIdReq, requestOptions: RequestOptions? = nil) async throws -> OrdersUpdateOffChrtReferenceIdRes {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/shipping/orders/update_off_chrt_reference_id/v1/\(orderId)",
            body: request,
            requestOptions: requestOptions,
            responseType: OrdersUpdateOffChrtReferenceIdRes.self
        )
    }

    /// Sets or clears (null) the coordinator's shipper account the order is attributed to, in any status. The account must be the order shipper's, created by the caller's org; billing puts it on the coordinator's receivable lines to the shipper. | (OrdersUpdateShipperAccountReq) -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.updateShipperAccountV1(
    ///         orderId: "order_id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func updateShipperAccountV1(orderId: String, request: Requests.OrdersUpdateShipperAccountReq, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/shipping/orders/update_shipper_account/v1/\(orderId)",
            body: request,
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Validates a draft order for staging and returns requirement results. | () -> (OrderDraftValidationResult)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.orders.validateDraftV1(orderId: "order_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func validateDraftV1(orderId: String, requestOptions: RequestOptions? = nil) async throws -> OrderDraftValidationResult {
        return try await httpClient.performRequest(
            method: .get,
            path: "/shipping/orders/validate_draft/v1/\(orderId)",
            requestOptions: requestOptions,
            responseType: OrderDraftValidationResult.self
        )
    }
}