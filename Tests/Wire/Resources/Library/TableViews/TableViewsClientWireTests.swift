import Foundation
import Testing
import Chrt

@Suite("TableViewsClient Wire Tests") struct TableViewsClientWireTests {
    @Test func createV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "_id": "_id",
                  "ag_grid_column_state": [
                    {
                      "aggFunc": "aggFunc",
                      "colId": "colId",
                      "flex": 1.1,
                      "hide": true,
                      "pinned": "left",
                      "pivot": true,
                      "pivotIndex": 1,
                      "rowGroup": true,
                      "rowGroupIndex": 1,
                      "sort": "asc",
                      "sortIndex": 1,
                      "width": 1.1
                    }
                  ],
                  "created_at_timestamp": "2024-01-15T09:30:00Z",
                  "created_by_user_id": "created_by_user_id",
                  "description": "description",
                  "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                  "last_edited_by_user_id": "last_edited_by_user_id",
                  "name": "name",
                  "org_id": "org_id",
                  "query": {
                    "expand": {
                      "expand_accounts": true,
                      "expand_cargos": true,
                      "expand_contacts": true,
                      "expand_coordinator_departments": true,
                      "expand_coordinator_org_company_name": true,
                      "expand_coordinator_org_handle": true,
                      "expand_coordinator_task_lists_to_apply_at_order_staging": true,
                      "expand_driver": true,
                      "expand_executor_departments": true,
                      "expand_executor_org_company_name": true,
                      "expand_executor_org_handle": true,
                      "expand_notification_intents_ad_hoc": true,
                      "expand_off_chrt_shipper_org_company_name": true,
                      "expand_shipper_org_company_name": true,
                      "expand_task_artifacts": true,
                      "expand_tasks": true
                    },
                    "filters": {
                      "awb_number": "awb_number",
                      "cancelled_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "cancelled_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "completed_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "completed_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "coordinator_assigned_user_ids": [
                        "coordinator_assigned_user_ids"
                      ],
                      "coordinator_department_ids": [
                        "coordinator_department_ids"
                      ],
                      "coordinator_labels": [
                        "coordinator_labels"
                      ],
                      "coordinator_org_id": "coordinator_org_id",
                      "coordinator_shipper_account_ids": [
                        "coordinator_shipper_account_ids"
                      ],
                      "draft_started_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "draft_started_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "exception_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "exception_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "executor_department_ids": [
                        "executor_department_ids"
                      ],
                      "executor_org_id": "executor_org_id",
                      "executor_task_group_statuses": [
                        "draft"
                      ],
                      "has_invoice": true,
                      "in_progress_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "in_progress_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "last_delivery_task_completed_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "last_delivery_task_completed_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "off_chrt_executor_org_data_id": "off_chrt_executor_org_data_id",
                      "off_chrt_shipper_org_data_id": "off_chrt_shipper_org_data_id",
                      "order_classification_by_task_group_type": [
                        "chrt_ground_provider"
                      ],
                      "order_ids": [
                        "order_ids"
                      ],
                      "provider_role": "coordinator",
                      "service_lines": [
                        "on_demand"
                      ],
                      "shipper_org_id": "shipper_org_id",
                      "staged_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "staged_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "statuses": [
                        "draft"
                      ]
                    },
                    "page": {
                      "number": 1,
                      "size": 1
                    },
                    "search": "search",
                    "sort": [
                      {}
                    ]
                  },
                  "schema_version": 1,
                  "table": "orders_for_provider_operators"
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TableView1(
            id: "_id",
            agGridColumnState: Optional([
                TableViewAgGridColumnState1(
                    aggFunc: Optional("aggFunc"),
                    colId: "colId",
                    flex: Optional(1.1),
                    hide: Optional(true),
                    pinned: Optional(Pinned.left),
                    pivot: Optional(true),
                    pivotIndex: Optional(1),
                    rowGroup: Optional(true),
                    rowGroupIndex: Optional(1),
                    sort: Optional(Sort.asc),
                    sortIndex: Optional(1),
                    width: Optional(1.1)
                )
            ]),
            createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            createdByUserId: "created_by_user_id",
            description: Optional("description"),
            lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            lastEditedByUserId: "last_edited_by_user_id",
            name: "name",
            orgId: "org_id",
            query: OrdersForProvidersQuery(
                expand: OrderAndTaskGroupExpandedReq(
                    expandAccounts: Optional(true),
                    expandCargos: Optional(true),
                    expandContacts: Optional(true),
                    expandCoordinatorDepartments: Optional(true),
                    expandCoordinatorOrgCompanyName: Optional(true),
                    expandCoordinatorOrgHandle: Optional(true),
                    expandCoordinatorTaskListsToApplyAtOrderStaging: Optional(true),
                    expandDriver: Optional(true),
                    expandExecutorDepartments: Optional(true),
                    expandExecutorOrgCompanyName: Optional(true),
                    expandExecutorOrgHandle: Optional(true),
                    expandNotificationIntentsAdHoc: Optional(true),
                    expandOffChrtShipperOrgCompanyName: Optional(true),
                    expandShipperOrgCompanyName: Optional(true),
                    expandTaskArtifacts: Optional(true),
                    expandTasks: Optional(true)
                ),
                filters: Optional(OrdersForProvidersFilters(
                    awbNumber: Optional("awb_number"),
                    cancelledAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    cancelledAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    completedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    completedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    coordinatorAssignedUserIds: Optional([
                        "coordinator_assigned_user_ids"
                    ]),
                    coordinatorDepartmentIds: Optional([
                        "coordinator_department_ids"
                    ]),
                    coordinatorLabels: Optional([
                        "coordinator_labels"
                    ]),
                    coordinatorOrgId: Optional("coordinator_org_id"),
                    coordinatorShipperAccountIds: Optional([
                        "coordinator_shipper_account_ids"
                    ]),
                    draftStartedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    draftStartedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    exceptionAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    exceptionAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    executorDepartmentIds: Optional([
                        "executor_department_ids"
                    ]),
                    executorOrgId: Optional("executor_org_id"),
                    executorTaskGroupStatuses: Optional([
                        TaskGroupStatusEnum1.draft
                    ]),
                    hasInvoice: Optional(true),
                    inProgressAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    inProgressAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastDeliveryTaskCompletedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastDeliveryTaskCompletedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    offChrtExecutorOrgDataId: Optional("off_chrt_executor_org_data_id"),
                    offChrtShipperOrgDataId: Optional("off_chrt_shipper_org_data_id"),
                    orderClassificationByTaskGroupType: Optional([
                        TaskGroupTypeEnum1.chrtGroundProvider
                    ]),
                    orderIds: Optional([
                        "order_ids"
                    ]),
                    providerRole: Optional(OrderProviderRoleEnum.coordinator),
                    serviceLines: Optional([
                        ServiceLineEnum.onDemand
                    ]),
                    shipperOrgId: Optional("shipper_org_id"),
                    stagedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    stagedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    statuses: Optional([
                        StatusesItem.orderStatusEnum1(
                            OrderStatusEnum1.draft
                        )
                    ])
                )),
                page: OrdersForProvidersPage(
                    number: Optional(1),
                    size: Optional(1)
                ),
                search: Optional("search"),
                sort: Optional([
                    OrdersForProvidersSort(

                    )
                ])
            ),
            schemaVersion: 1,
            table: .ordersForProviderOperators
        )
        let response = try await client.library.tableViews.createV1(
            request: .init(
                name: "name",
                query: OrdersForProvidersQuery(
                    expand: OrderAndTaskGroupExpandedReq(

                    ),
                    page: OrdersForProvidersPage(

                    )
                ),
                schemaVersion: 1,
                table: .ordersForProviderOperators
            ),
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
        let response = try await client.library.tableViews.deleteV1(
            tableViewId: "table_view_id",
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
                      "ag_grid_column_state": [
                        {
                          "colId": "colId"
                        }
                      ],
                      "created_at_timestamp": "2024-01-15T09:30:00Z",
                      "created_by_user_id": "created_by_user_id",
                      "description": "description",
                      "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                      "last_edited_by_user_id": "last_edited_by_user_id",
                      "name": "name",
                      "org_id": "org_id",
                      "query": {
                        "expand": {},
                        "page": {}
                      },
                      "schema_version": 1,
                      "table": "orders_for_provider_operators"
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
        let expectedResponse = TableViewListRes(
            items: [
                TableView1(
                    id: "_id",
                    agGridColumnState: Optional([
                        TableViewAgGridColumnState1(
                            colId: "colId"
                        )
                    ]),
                    createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    createdByUserId: "created_by_user_id",
                    description: Optional("description"),
                    lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    lastEditedByUserId: "last_edited_by_user_id",
                    name: "name",
                    orgId: "org_id",
                    query: OrdersForProvidersQuery(
                        expand: OrderAndTaskGroupExpandedReq(

                        ),
                        page: OrdersForProvidersPage(

                        )
                    ),
                    schemaVersion: 1,
                    table: .ordersForProviderOperators
                )
            ],
            totalCount: 1
        )
        let response = try await client.library.tableViews.listV1(
            sortBy: .name,
            sortOrder: .asc,
            page: 1,
            pageSize: 1,
            filterTable: [
                .ordersForProviderOperators
            ],
            filterCreatedByUserId: "filter_created_by_user_id",
            filterLastEditedByUserId: "filter_last_edited_by_user_id",
            filterCreatedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCreatedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterLastEditedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterLastEditedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "_id": "_id",
                  "ag_grid_column_state": [
                    {
                      "aggFunc": "aggFunc",
                      "colId": "colId",
                      "flex": 1.1,
                      "hide": true,
                      "pinned": "left",
                      "pivot": true,
                      "pivotIndex": 1,
                      "rowGroup": true,
                      "rowGroupIndex": 1,
                      "sort": "asc",
                      "sortIndex": 1,
                      "width": 1.1
                    }
                  ],
                  "created_at_timestamp": "2024-01-15T09:30:00Z",
                  "created_by_user_id": "created_by_user_id",
                  "description": "description",
                  "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                  "last_edited_by_user_id": "last_edited_by_user_id",
                  "name": "name",
                  "org_id": "org_id",
                  "query": {
                    "expand": {
                      "expand_accounts": true,
                      "expand_cargos": true,
                      "expand_contacts": true,
                      "expand_coordinator_departments": true,
                      "expand_coordinator_org_company_name": true,
                      "expand_coordinator_org_handle": true,
                      "expand_coordinator_task_lists_to_apply_at_order_staging": true,
                      "expand_driver": true,
                      "expand_executor_departments": true,
                      "expand_executor_org_company_name": true,
                      "expand_executor_org_handle": true,
                      "expand_notification_intents_ad_hoc": true,
                      "expand_off_chrt_shipper_org_company_name": true,
                      "expand_shipper_org_company_name": true,
                      "expand_task_artifacts": true,
                      "expand_tasks": true
                    },
                    "filters": {
                      "awb_number": "awb_number",
                      "cancelled_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "cancelled_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "completed_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "completed_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "coordinator_assigned_user_ids": [
                        "coordinator_assigned_user_ids"
                      ],
                      "coordinator_department_ids": [
                        "coordinator_department_ids"
                      ],
                      "coordinator_labels": [
                        "coordinator_labels"
                      ],
                      "coordinator_org_id": "coordinator_org_id",
                      "coordinator_shipper_account_ids": [
                        "coordinator_shipper_account_ids"
                      ],
                      "draft_started_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "draft_started_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "exception_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "exception_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "executor_department_ids": [
                        "executor_department_ids"
                      ],
                      "executor_org_id": "executor_org_id",
                      "executor_task_group_statuses": [
                        "draft"
                      ],
                      "has_invoice": true,
                      "in_progress_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "in_progress_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "last_delivery_task_completed_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "last_delivery_task_completed_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "off_chrt_executor_org_data_id": "off_chrt_executor_org_data_id",
                      "off_chrt_shipper_org_data_id": "off_chrt_shipper_org_data_id",
                      "order_classification_by_task_group_type": [
                        "chrt_ground_provider"
                      ],
                      "order_ids": [
                        "order_ids"
                      ],
                      "provider_role": "coordinator",
                      "service_lines": [
                        "on_demand"
                      ],
                      "shipper_org_id": "shipper_org_id",
                      "staged_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "staged_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "statuses": [
                        "draft"
                      ]
                    },
                    "page": {
                      "number": 1,
                      "size": 1
                    },
                    "search": "search",
                    "sort": [
                      {}
                    ]
                  },
                  "schema_version": 1,
                  "table": "orders_for_provider_operators"
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TableView1(
            id: "_id",
            agGridColumnState: Optional([
                TableViewAgGridColumnState1(
                    aggFunc: Optional("aggFunc"),
                    colId: "colId",
                    flex: Optional(1.1),
                    hide: Optional(true),
                    pinned: Optional(Pinned.left),
                    pivot: Optional(true),
                    pivotIndex: Optional(1),
                    rowGroup: Optional(true),
                    rowGroupIndex: Optional(1),
                    sort: Optional(Sort.asc),
                    sortIndex: Optional(1),
                    width: Optional(1.1)
                )
            ]),
            createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            createdByUserId: "created_by_user_id",
            description: Optional("description"),
            lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            lastEditedByUserId: "last_edited_by_user_id",
            name: "name",
            orgId: "org_id",
            query: OrdersForProvidersQuery(
                expand: OrderAndTaskGroupExpandedReq(
                    expandAccounts: Optional(true),
                    expandCargos: Optional(true),
                    expandContacts: Optional(true),
                    expandCoordinatorDepartments: Optional(true),
                    expandCoordinatorOrgCompanyName: Optional(true),
                    expandCoordinatorOrgHandle: Optional(true),
                    expandCoordinatorTaskListsToApplyAtOrderStaging: Optional(true),
                    expandDriver: Optional(true),
                    expandExecutorDepartments: Optional(true),
                    expandExecutorOrgCompanyName: Optional(true),
                    expandExecutorOrgHandle: Optional(true),
                    expandNotificationIntentsAdHoc: Optional(true),
                    expandOffChrtShipperOrgCompanyName: Optional(true),
                    expandShipperOrgCompanyName: Optional(true),
                    expandTaskArtifacts: Optional(true),
                    expandTasks: Optional(true)
                ),
                filters: Optional(OrdersForProvidersFilters(
                    awbNumber: Optional("awb_number"),
                    cancelledAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    cancelledAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    completedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    completedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    coordinatorAssignedUserIds: Optional([
                        "coordinator_assigned_user_ids"
                    ]),
                    coordinatorDepartmentIds: Optional([
                        "coordinator_department_ids"
                    ]),
                    coordinatorLabels: Optional([
                        "coordinator_labels"
                    ]),
                    coordinatorOrgId: Optional("coordinator_org_id"),
                    coordinatorShipperAccountIds: Optional([
                        "coordinator_shipper_account_ids"
                    ]),
                    draftStartedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    draftStartedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    exceptionAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    exceptionAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    executorDepartmentIds: Optional([
                        "executor_department_ids"
                    ]),
                    executorOrgId: Optional("executor_org_id"),
                    executorTaskGroupStatuses: Optional([
                        TaskGroupStatusEnum1.draft
                    ]),
                    hasInvoice: Optional(true),
                    inProgressAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    inProgressAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastDeliveryTaskCompletedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastDeliveryTaskCompletedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    offChrtExecutorOrgDataId: Optional("off_chrt_executor_org_data_id"),
                    offChrtShipperOrgDataId: Optional("off_chrt_shipper_org_data_id"),
                    orderClassificationByTaskGroupType: Optional([
                        TaskGroupTypeEnum1.chrtGroundProvider
                    ]),
                    orderIds: Optional([
                        "order_ids"
                    ]),
                    providerRole: Optional(OrderProviderRoleEnum.coordinator),
                    serviceLines: Optional([
                        ServiceLineEnum.onDemand
                    ]),
                    shipperOrgId: Optional("shipper_org_id"),
                    stagedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    stagedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    statuses: Optional([
                        StatusesItem.orderStatusEnum1(
                            OrderStatusEnum1.draft
                        )
                    ])
                )),
                page: OrdersForProvidersPage(
                    number: Optional(1),
                    size: Optional(1)
                ),
                search: Optional("search"),
                sort: Optional([
                    OrdersForProvidersSort(

                    )
                ])
            ),
            schemaVersion: 1,
            table: .ordersForProviderOperators
        )
        let response = try await client.library.tableViews.updateV1(
            tableViewId: "table_view_id",
            request: .init(),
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
                  "_id": "_id",
                  "ag_grid_column_state": [
                    {
                      "aggFunc": "aggFunc",
                      "colId": "colId",
                      "flex": 1.1,
                      "hide": true,
                      "pinned": "left",
                      "pivot": true,
                      "pivotIndex": 1,
                      "rowGroup": true,
                      "rowGroupIndex": 1,
                      "sort": "asc",
                      "sortIndex": 1,
                      "width": 1.1
                    }
                  ],
                  "created_at_timestamp": "2024-01-15T09:30:00Z",
                  "created_by_user_id": "created_by_user_id",
                  "description": "description",
                  "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                  "last_edited_by_user_id": "last_edited_by_user_id",
                  "name": "name",
                  "org_id": "org_id",
                  "query": {
                    "expand": {
                      "expand_accounts": true,
                      "expand_cargos": true,
                      "expand_contacts": true,
                      "expand_coordinator_departments": true,
                      "expand_coordinator_org_company_name": true,
                      "expand_coordinator_org_handle": true,
                      "expand_coordinator_task_lists_to_apply_at_order_staging": true,
                      "expand_driver": true,
                      "expand_executor_departments": true,
                      "expand_executor_org_company_name": true,
                      "expand_executor_org_handle": true,
                      "expand_notification_intents_ad_hoc": true,
                      "expand_off_chrt_shipper_org_company_name": true,
                      "expand_shipper_org_company_name": true,
                      "expand_task_artifacts": true,
                      "expand_tasks": true
                    },
                    "filters": {
                      "awb_number": "awb_number",
                      "cancelled_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "cancelled_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "completed_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "completed_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "coordinator_assigned_user_ids": [
                        "coordinator_assigned_user_ids"
                      ],
                      "coordinator_department_ids": [
                        "coordinator_department_ids"
                      ],
                      "coordinator_labels": [
                        "coordinator_labels"
                      ],
                      "coordinator_org_id": "coordinator_org_id",
                      "coordinator_shipper_account_ids": [
                        "coordinator_shipper_account_ids"
                      ],
                      "draft_started_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "draft_started_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "exception_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "exception_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "executor_department_ids": [
                        "executor_department_ids"
                      ],
                      "executor_org_id": "executor_org_id",
                      "executor_task_group_statuses": [
                        "draft"
                      ],
                      "has_invoice": true,
                      "in_progress_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "in_progress_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "last_delivery_task_completed_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "last_delivery_task_completed_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "off_chrt_executor_org_data_id": "off_chrt_executor_org_data_id",
                      "off_chrt_shipper_org_data_id": "off_chrt_shipper_org_data_id",
                      "order_classification_by_task_group_type": [
                        "chrt_ground_provider"
                      ],
                      "order_ids": [
                        "order_ids"
                      ],
                      "provider_role": "coordinator",
                      "service_lines": [
                        "on_demand"
                      ],
                      "shipper_org_id": "shipper_org_id",
                      "staged_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "staged_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "statuses": [
                        "draft"
                      ]
                    },
                    "page": {
                      "number": 1,
                      "size": 1
                    },
                    "search": "search",
                    "sort": [
                      {}
                    ]
                  },
                  "schema_version": 1,
                  "table": "orders_for_provider_operators"
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TableView1(
            id: "_id",
            agGridColumnState: Optional([
                TableViewAgGridColumnState1(
                    aggFunc: Optional("aggFunc"),
                    colId: "colId",
                    flex: Optional(1.1),
                    hide: Optional(true),
                    pinned: Optional(Pinned.left),
                    pivot: Optional(true),
                    pivotIndex: Optional(1),
                    rowGroup: Optional(true),
                    rowGroupIndex: Optional(1),
                    sort: Optional(Sort.asc),
                    sortIndex: Optional(1),
                    width: Optional(1.1)
                )
            ]),
            createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            createdByUserId: "created_by_user_id",
            description: Optional("description"),
            lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            lastEditedByUserId: "last_edited_by_user_id",
            name: "name",
            orgId: "org_id",
            query: OrdersForProvidersQuery(
                expand: OrderAndTaskGroupExpandedReq(
                    expandAccounts: Optional(true),
                    expandCargos: Optional(true),
                    expandContacts: Optional(true),
                    expandCoordinatorDepartments: Optional(true),
                    expandCoordinatorOrgCompanyName: Optional(true),
                    expandCoordinatorOrgHandle: Optional(true),
                    expandCoordinatorTaskListsToApplyAtOrderStaging: Optional(true),
                    expandDriver: Optional(true),
                    expandExecutorDepartments: Optional(true),
                    expandExecutorOrgCompanyName: Optional(true),
                    expandExecutorOrgHandle: Optional(true),
                    expandNotificationIntentsAdHoc: Optional(true),
                    expandOffChrtShipperOrgCompanyName: Optional(true),
                    expandShipperOrgCompanyName: Optional(true),
                    expandTaskArtifacts: Optional(true),
                    expandTasks: Optional(true)
                ),
                filters: Optional(OrdersForProvidersFilters(
                    awbNumber: Optional("awb_number"),
                    cancelledAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    cancelledAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    completedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    completedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    coordinatorAssignedUserIds: Optional([
                        "coordinator_assigned_user_ids"
                    ]),
                    coordinatorDepartmentIds: Optional([
                        "coordinator_department_ids"
                    ]),
                    coordinatorLabels: Optional([
                        "coordinator_labels"
                    ]),
                    coordinatorOrgId: Optional("coordinator_org_id"),
                    coordinatorShipperAccountIds: Optional([
                        "coordinator_shipper_account_ids"
                    ]),
                    draftStartedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    draftStartedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    exceptionAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    exceptionAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    executorDepartmentIds: Optional([
                        "executor_department_ids"
                    ]),
                    executorOrgId: Optional("executor_org_id"),
                    executorTaskGroupStatuses: Optional([
                        TaskGroupStatusEnum1.draft
                    ]),
                    hasInvoice: Optional(true),
                    inProgressAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    inProgressAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastDeliveryTaskCompletedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastDeliveryTaskCompletedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    offChrtExecutorOrgDataId: Optional("off_chrt_executor_org_data_id"),
                    offChrtShipperOrgDataId: Optional("off_chrt_shipper_org_data_id"),
                    orderClassificationByTaskGroupType: Optional([
                        TaskGroupTypeEnum1.chrtGroundProvider
                    ]),
                    orderIds: Optional([
                        "order_ids"
                    ]),
                    providerRole: Optional(OrderProviderRoleEnum.coordinator),
                    serviceLines: Optional([
                        ServiceLineEnum.onDemand
                    ]),
                    shipperOrgId: Optional("shipper_org_id"),
                    stagedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    stagedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    statuses: Optional([
                        StatusesItem.orderStatusEnum1(
                            OrderStatusEnum1.draft
                        )
                    ])
                )),
                page: OrdersForProvidersPage(
                    number: Optional(1),
                    size: Optional(1)
                ),
                search: Optional("search"),
                sort: Optional([
                    OrdersForProvidersSort(

                    )
                ])
            ),
            schemaVersion: 1,
            table: .ordersForProviderOperators
        )
        let response = try await client.library.tableViews.getV1(
            tableViewId: "table_view_id",
            table: .ordersForProviderOperators,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}