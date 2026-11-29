import Foundation
import Testing
import Chrt

@Suite("OperationsTasksClient Wire Tests") struct OperationsTasksClientWireTests {
    @Test func addCommentV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                string
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = "string"
        let response = try await client.operations.operationsTasks.addCommentV1(
            taskId: "task_id",
            request: .init(comment: "comment"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func applyTimeDeltaToDeadlineTimestampsV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "updated_count": 1
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OperationsTasksDeadlineTimestampsUpdateRes1(
            updatedCount: 1
        )
        let response = try await client.operations.operationsTasks.applyTimeDeltaToDeadlineTimestampsV1(
            request: .init(
                operationsTaskIds: [
                    "operations_task_ids"
                ],
                timeDelta: "time_delta"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteCommentV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                true
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = true
        let response = try await client.operations.operationsTasks.deleteCommentV1(
            taskId: "task_id",
            commentId: "comment_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func expandedListV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "items": [
                    {
                      "assigned_users": [
                        {
                          "role": "owner",
                          "user_id": "user_id"
                        }
                      ],
                      "department": {
                        "_id": "_id",
                        "created_at": "2024-01-15T09:30:00Z",
                        "created_by_user_id": "created_by_user_id",
                        "department_type": "aerospace",
                        "name": "name",
                        "org_id": "org_id",
                        "schema_version": 1,
                        "short_id": "123-456"
                      },
                      "operations_task": {
                        "_id": "_id",
                        "description": "description",
                        "order_id": "order_id",
                        "order_short_id": "1234-5678",
                        "org_id": "org_id",
                        "schema_version": 1,
                        "task_type": "review_order_details",
                        "title": "title"
                      },
                      "operations_task_list": {
                        "_id": "_id",
                        "created_at_timestamp": "2024-01-15T09:30:00Z",
                        "created_by_user_id": "created_by_user_id",
                        "name": "name",
                        "org_id": "org_id",
                        "schema_version": 1,
                        "updated_at_timestamp": "2024-01-15T09:30:00Z"
                      }
                    }
                  ],
                  "total_count": 1
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OperationsTaskExpandedListRes(
            items: [
                OperationsTaskExpandedListItem(
                    assignedUsers: [
                        OrgMemberDetails(
                            role: OrgRoleEnum.owner,
                            userId: "user_id"
                        )
                    ],
                    department: Optional(Department1(
                        id: "_id",
                        createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        createdByUserId: "created_by_user_id",
                        departmentType: DepartmentTypeEnum.aerospace,
                        name: "name",
                        orgId: "org_id",
                        schemaVersion: 1,
                        shortId: "123-456"
                    )),
                    operationsTask: OperationsTask1(
                        id: "_id",
                        description: "description",
                        orderId: "order_id",
                        orderShortId: "1234-5678",
                        orgId: "org_id",
                        schemaVersion: 1,
                        taskType: OperationsTaskTypeEnum.reviewOrderDetails,
                        title: "title"
                    ),
                    operationsTaskList: Optional(OperationsTaskList1(
                        id: "_id",
                        createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        createdByUserId: "created_by_user_id",
                        name: "name",
                        orgId: "org_id",
                        schemaVersion: 1,
                        updatedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                    ))
                )
            ],
            totalCount: 1
        )
        let response = try await client.operations.operationsTasks.expandedListV1(
            sortBy: .deadlineTimestamp,
            sortOrder: .asc,
            page: 1,
            pageSize: 1,
            search: "search",
            filterOperationsTaskIds: [
                "filter_operations_task_ids"
            ],
            filterOrderIds: [
                "filter_order_ids"
            ],
            filterOrderShortId: "1234-5678",
            filterOrderOffChrtReferenceId: "filter_order_off_chrt_reference_id",
            filterDepartmentIds: [
                "filter_department_ids"
            ],
            filterTaskType: [
                .reviewOrderDetails
            ],
            filterStatus: [
                .notStarted
            ],
            filterAssignedUserId: "filter_assigned_user_id",
            filterSourceTaskListId: "filter_source_task_list_id",
            filterEntryTag: "filter_entry_tag",
            filterDeadlineGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterDeadlineLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "items": [
                    {
                      "_id": "_id",
                      "assigned_user_ids": [
                        "assigned_user_ids"
                      ],
                      "comments": [
                        {
                          "comment": "comment",
                          "timestamp": "2024-01-15T09:30:00Z",
                          "user_id": "user_id"
                        }
                      ],
                      "completed_at_timestamp": "2024-01-15T09:30:00Z",
                      "completed_by_user_id": "completed_by_user_id",
                      "deadline_timestamp": "2024-01-15T09:30:00Z",
                      "department_id": "department_id",
                      "description": "description",
                      "entry_tag": "entry_tag",
                      "order_id": "order_id",
                      "order_off_chrt_reference_id": "order_off_chrt_reference_id",
                      "order_short_id": "1234-5678",
                      "org_id": "org_id",
                      "schema_version": 1,
                      "source_task_list_id": "source_task_list_id",
                      "status": "not_started",
                      "task_type": "review_order_details",
                      "title": "title"
                    }
                  ],
                  "total_count": 1
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OperationsTaskListRes(
            items: [
                OperationsTask1(
                    id: "_id",
                    assignedUserIds: Optional([
                        "assigned_user_ids"
                    ]),
                    comments: Optional([
                        OperationsTaskComment1(
                            comment: "comment",
                            timestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                            userId: "user_id"
                        )
                    ]),
                    completedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    completedByUserId: Optional("completed_by_user_id"),
                    deadlineTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    departmentId: Optional("department_id"),
                    description: "description",
                    entryTag: Optional("entry_tag"),
                    orderId: "order_id",
                    orderOffChrtReferenceId: Optional("order_off_chrt_reference_id"),
                    orderShortId: "1234-5678",
                    orgId: "org_id",
                    schemaVersion: 1,
                    sourceTaskListId: Optional("source_task_list_id"),
                    status: Optional(OperationsTaskStatusEnum.notStarted),
                    taskType: OperationsTaskTypeEnum.reviewOrderDetails,
                    title: "title"
                )
            ],
            totalCount: 1
        )
        let response = try await client.operations.operationsTasks.listV1(
            sortBy: .deadlineTimestamp,
            sortOrder: .asc,
            page: 1,
            pageSize: 1,
            search: "search",
            filterOperationsTaskIds: [
                "filter_operations_task_ids"
            ],
            filterOrderIds: [
                "filter_order_ids"
            ],
            filterOrderShortId: "1234-5678",
            filterOrderOffChrtReferenceId: "filter_order_off_chrt_reference_id",
            filterDepartmentIds: [
                "filter_department_ids"
            ],
            filterTaskType: [
                .reviewOrderDetails
            ],
            filterStatus: [
                .notStarted
            ],
            filterAssignedUserId: "filter_assigned_user_id",
            filterSourceTaskListId: "filter_source_task_list_id",
            filterEntryTag: "filter_entry_tag",
            filterDeadlineGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterDeadlineLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func setDeadlineTimestampsV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "updated_count": 1
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OperationsTasksDeadlineTimestampsUpdateRes1(
            updatedCount: 1
        )
        let response = try await client.operations.operationsTasks.setDeadlineTimestampsV1(
            request: .init(updates: [
                OperationsTaskDeadlineTimestampUpdate1(
                    deadlineTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    operationsTaskId: "operations_task_id"
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func setStatusV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "updated_count": 1
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OperationsTasksStatusUpdateRes1(
            updatedCount: 1
        )
        let response = try await client.operations.operationsTasks.setStatusV1(
            request: .init(
                operationsTaskIds: [
                    "operations_task_ids"
                ],
                status: .notStarted
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func typeaheadV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                [
                  {
                    "type": "entry_tag",
                    "values": [
                      {
                        "operations_task_ids": [
                          "operations_task_ids"
                        ],
                        "value": "value"
                      }
                    ]
                  }
                ]
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            OperationsTaskTypeaheadResult(
                type: .entryTag,
                values: Optional([
                    OperationsTaskTypeaheadValue(
                        operationsTaskIds: [
                            "operations_task_ids"
                        ],
                        value: "value"
                    )
                ])
            )
        ]
        let response = try await client.operations.operationsTasks.typeaheadV1(
            query: "query",
            limit: 1,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateDepartmentManyV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "updated_count": 1
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OperationsTasksUpdateDepartmentManyRes(
            updatedCount: 1
        )
        let response = try await client.operations.operationsTasks.updateDepartmentManyV1(
            request: .init(operationsTaskIds: [
                "operations_task_ids"
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                string
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = "string"
        let response = try await client.operations.operationsTasks.createV1(
            request: .init(
                description: "description",
                orderId: "order_id",
                schemaVersion: 1,
                taskType: .reviewOrderDetails,
                title: "title"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "allowed_actions": [
                    "readOrderForShipper"
                  ],
                  "operations_task": {
                    "_id": "_id",
                    "assigned_user_ids": [
                      "assigned_user_ids"
                    ],
                    "comments": [
                      {
                        "comment": "comment",
                        "timestamp": "2024-01-15T09:30:00Z",
                        "user_id": "user_id"
                      }
                    ],
                    "completed_at_timestamp": "2024-01-15T09:30:00Z",
                    "completed_by_user_id": "completed_by_user_id",
                    "deadline_timestamp": "2024-01-15T09:30:00Z",
                    "department_id": "department_id",
                    "description": "description",
                    "entry_tag": "entry_tag",
                    "order_id": "order_id",
                    "order_off_chrt_reference_id": "order_off_chrt_reference_id",
                    "order_short_id": "1234-5678",
                    "org_id": "org_id",
                    "schema_version": 1,
                    "source_task_list_id": "source_task_list_id",
                    "status": "not_started",
                    "task_type": "review_order_details",
                    "title": "title"
                  }
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OperationsTaskExpandedRes(
            allowedActions: [
                OperationsTaskExpandedResAllowedActionsItem.shippingActionEnum(
                    ShippingActionEnum.readOrderForShipper
                )
            ],
            operationsTask: OperationsTask1(
                id: "_id",
                assignedUserIds: Optional([
                    "assigned_user_ids"
                ]),
                comments: Optional([
                    OperationsTaskComment1(
                        comment: "comment",
                        timestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        userId: "user_id"
                    )
                ]),
                completedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                completedByUserId: Optional("completed_by_user_id"),
                deadlineTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                departmentId: Optional("department_id"),
                description: "description",
                entryTag: Optional("entry_tag"),
                orderId: "order_id",
                orderOffChrtReferenceId: Optional("order_off_chrt_reference_id"),
                orderShortId: "1234-5678",
                orgId: "org_id",
                schemaVersion: 1,
                sourceTaskListId: Optional("source_task_list_id"),
                status: Optional(OperationsTaskStatusEnum.notStarted),
                taskType: OperationsTaskTypeEnum.reviewOrderDetails,
                title: "title"
            )
        )
        let response = try await client.operations.operationsTasks.getV1(
            taskId: "task_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                true
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = true
        let response = try await client.operations.operationsTasks.deleteV1(
            taskId: "task_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                true
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = true
        let response = try await client.operations.operationsTasks.updateV1(
            taskId: "task_id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}