import Foundation

public final class TaskGroupsClient: Sendable {
    public let expanded: TaskGroupsExpandedClient
    public let messages: MessagesClient
    public let s3Object: TaskGroupsS3ObjectClient
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.expanded = TaskGroupsExpandedClient(config: config)
        self.messages = MessagesClient(config: config)
        self.s3Object = TaskGroupsS3ObjectClient(config: config)
        self.httpClient = HTTPClient(config: config)
    }

    /// Adds a message to a task group's message log. | (AddMessageReq) -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.taskGroups.addMessageV1(
    ///         taskGroupId: "task_group_id",
    ///         request: .init(message: "message")
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func addMessageV1(taskGroupId: String, request: Requests.AddMessageReq, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .post,
            path: "/shipping/task_groups/add_message/v1/\(taskGroupId)",
            body: request,
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Finds task groups the caller's provider org coordinates or executes (drafts only if it created them) whose short ID, order short ID, or off-CHRT reference ID equals or starts with the query (3+ characters), ignoring case and punctuation. Whole references rank first. | () -> (TaskGroupsSearchRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.taskGroups.searchV1(
    ///         query: "query",
    ///         limit: 1
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter query: Task group reference, whole or its start
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func searchV1(query: String, limit: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> TaskGroupsSearchRes {
        return try await httpClient.performRequest(
            method: .get,
            path: "/shipping/task_groups/search/v1",
            queryParams: [
                "query": .string(query), 
                "limit": limit.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: TaskGroupsSearchRes.self
        )
    }

    /// Starts a task group by transitioning it from STAGED to IN_PROGRESS and syncing related order state. | () -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.taskGroups.startV1(taskGroupId: "task_group_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func startV1(taskGroupId: String, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .put,
            path: "/shipping/task_groups/start/v1/\(taskGroupId)",
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Lists driving miles to each task in a ground task group, in task order, measured from the previous task or directly from the first task. Miles are null when there is nothing to measure from, a location is missing, or the distance lookup fails. | () -> (list[TaskMilesListItem])
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.shipping.taskGroups.getTaskMilesV1(
    ///         taskGroupId: "task_group_id",
    ///         measuredFrom: .firstTask
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getTaskMilesV1(taskGroupId: String, measuredFrom: TaskMilesMeasuredFromEnum, requestOptions: RequestOptions? = nil) async throws -> [TaskMilesListItem] {
        return try await httpClient.performRequest(
            method: .get,
            path: "/shipping/task_groups/task_miles/v1/\(taskGroupId)",
            queryParams: [
                "measured_from": .string(measuredFrom.rawValue)
            ],
            requestOptions: requestOptions,
            responseType: [TaskMilesListItem].self
        )
    }
}