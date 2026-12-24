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
                      "executor_department_ids": [
                        "executor_department_ids"
                      ],
                      "executor_labels": [
                        "executor_labels"
                      ],
                      "executor_org_id": "executor_org_id",
                      "executor_task_group_statuses": [
                        "draft"
                      ],
                      "has_invoice": true,
                      "off_chrt_executor_org_data_id": "off_chrt_executor_org_data_id",
                      "off_chrt_shipper_org_data_id": "off_chrt_shipper_org_data_id",
                      "order_classification_by_task_group_type": [
                        "chrt_ground_provider"
                      ],
                      "order_ids": [
                        "order_ids"
                      ],
                      "order_statuses": [
                        "draft"
                      ],
                      "provider_role": "coordinator",
                      "service_lines": [
                        "on_demand"
                      ],
                      "shipper_org_id": "shipper_org_id",
                      "time_range": {
                        "field": "draft_started_at_timestamp"
                      }
                    },
                    "page": 1,
                    "page_size": 1,
                    "search": {
                      "target": "order_references",
                      "text": "text"
                    },
                    "sort": [
                      {}
                    ],
                    "task_filter": {
                      "actions": [
                        "chrt_ground_provider__pickup"
                      ],
                      "geo_circle": {
                        "latitude": 1.1,
                        "longitude": 1.1,
                        "radius_meters": 1.1
                      },
                      "planned_window": {
                        "end_offset_seconds": 1,
                        "mode": "overlaps",
                        "start_offset_seconds": 1
                      },
                      "recorded_event": {
                        "end_offset_seconds": 1,
                        "event": "draft_started",
                        "start_offset_seconds": 1
                      },
                      "statuses": [
                        "draft"
                      ]
                    }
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
            query: OrdersForProvidersTableReq(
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
                    executorDepartmentIds: Optional([
                        "executor_department_ids"
                    ]),
                    executorLabels: Optional([
                        "executor_labels"
                    ]),
                    executorOrgId: Optional("executor_org_id"),
                    executorTaskGroupStatuses: Optional([
                        TaskGroupStatusEnum1.draft
                    ]),
                    hasInvoice: Optional(true),
                    offChrtExecutorOrgDataId: Optional("off_chrt_executor_org_data_id"),
                    offChrtShipperOrgDataId: Optional("off_chrt_shipper_org_data_id"),
                    orderClassificationByTaskGroupType: Optional([
                        TaskGroupTypeEnum1.chrtGroundProvider
                    ]),
                    orderIds: Optional([
                        "order_ids"
                    ]),
                    orderStatuses: Optional([
                        OrderStatusEnum1.draft
                    ]),
                    providerRole: Optional(OrderProviderRoleEnum.coordinator),
                    serviceLines: Optional([
                        ServiceLineEnum.onDemand
                    ]),
                    shipperOrgId: Optional("shipper_org_id"),
                    timeRange: Optional(OrdersForProvidersOrderTimeRange(
                        field: OrdersForProvidersOrderTimestampField.draftStartedAtTimestamp
                    ))
                )),
                page: Optional(1),
                pageSize: Optional(1),
                search: Optional(OrdersForProvidersSearch(
                    target: OrdersForProvidersSearchTarget.orderReferences,
                    text: "text"
                )),
                sort: Optional([
                    OrdersForProvidersSort(

                    )
                ]),
                taskFilter: Optional(OrdersForProvidersTaskFilter(
                    actions: Optional([
                        ActionsItem.chrtGroundProviderTaskActionEnum1(
                            ChrtGroundProviderTaskActionEnum1.chrtGroundProviderPickup
                        )
                    ]),
                    geoCircle: Optional(OrdersForProvidersGeoCircle(
                        latitude: 1.1,
                        longitude: 1.1,
                        radiusMeters: 1.1
                    )),
                    plannedWindow: Optional(OrdersForProvidersPlannedWindowFilter(
                        endOffsetSeconds: 1,
                        mode: OrdersForProvidersPlannedWindowMode.overlaps,
                        startOffsetSeconds: 1
                    )),
                    recordedEvent: Optional(OrdersForProvidersTaskEventFilter(
                        endOffsetSeconds: 1,
                        event: OrdersForProvidersTaskEvent.draftStarted,
                        startOffsetSeconds: 1
                    )),
                    statuses: Optional([
                        TaskStatusEnum1.draft
                    ])
                ))
            ),
            schemaVersion: 1,
            table: .ordersForProviderOperators
        )
        let response = try await client.library.tableViews.createV1(
            request: .init(
                name: "name",
                query: OrdersForProvidersTableReq(
                    expand: OrderAndTaskGroupExpandedReq(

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
                        "expand": {}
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
                    query: OrdersForProvidersTableReq(
                        expand: OrderAndTaskGroupExpandedReq(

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
                      "executor_department_ids": [
                        "executor_department_ids"
                      ],
                      "executor_labels": [
                        "executor_labels"
                      ],
                      "executor_org_id": "executor_org_id",
                      "executor_task_group_statuses": [
                        "draft"
                      ],
                      "has_invoice": true,
                      "off_chrt_executor_org_data_id": "off_chrt_executor_org_data_id",
                      "off_chrt_shipper_org_data_id": "off_chrt_shipper_org_data_id",
                      "order_classification_by_task_group_type": [
                        "chrt_ground_provider"
                      ],
                      "order_ids": [
                        "order_ids"
                      ],
                      "order_statuses": [
                        "draft"
                      ],
                      "provider_role": "coordinator",
                      "service_lines": [
                        "on_demand"
                      ],
                      "shipper_org_id": "shipper_org_id",
                      "time_range": {
                        "field": "draft_started_at_timestamp"
                      }
                    },
                    "page": 1,
                    "page_size": 1,
                    "search": {
                      "target": "order_references",
                      "text": "text"
                    },
                    "sort": [
                      {}
                    ],
                    "task_filter": {
                      "actions": [
                        "chrt_ground_provider__pickup"
                      ],
                      "geo_circle": {
                        "latitude": 1.1,
                        "longitude": 1.1,
                        "radius_meters": 1.1
                      },
                      "planned_window": {
                        "end_offset_seconds": 1,
                        "mode": "overlaps",
                        "start_offset_seconds": 1
                      },
                      "recorded_event": {
                        "end_offset_seconds": 1,
                        "event": "draft_started",
                        "start_offset_seconds": 1
                      },
                      "statuses": [
                        "draft"
                      ]
                    }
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
            query: OrdersForProvidersTableReq(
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
                    executorDepartmentIds: Optional([
                        "executor_department_ids"
                    ]),
                    executorLabels: Optional([
                        "executor_labels"
                    ]),
                    executorOrgId: Optional("executor_org_id"),
                    executorTaskGroupStatuses: Optional([
                        TaskGroupStatusEnum1.draft
                    ]),
                    hasInvoice: Optional(true),
                    offChrtExecutorOrgDataId: Optional("off_chrt_executor_org_data_id"),
                    offChrtShipperOrgDataId: Optional("off_chrt_shipper_org_data_id"),
                    orderClassificationByTaskGroupType: Optional([
                        TaskGroupTypeEnum1.chrtGroundProvider
                    ]),
                    orderIds: Optional([
                        "order_ids"
                    ]),
                    orderStatuses: Optional([
                        OrderStatusEnum1.draft
                    ]),
                    providerRole: Optional(OrderProviderRoleEnum.coordinator),
                    serviceLines: Optional([
                        ServiceLineEnum.onDemand
                    ]),
                    shipperOrgId: Optional("shipper_org_id"),
                    timeRange: Optional(OrdersForProvidersOrderTimeRange(
                        field: OrdersForProvidersOrderTimestampField.draftStartedAtTimestamp
                    ))
                )),
                page: Optional(1),
                pageSize: Optional(1),
                search: Optional(OrdersForProvidersSearch(
                    target: OrdersForProvidersSearchTarget.orderReferences,
                    text: "text"
                )),
                sort: Optional([
                    OrdersForProvidersSort(

                    )
                ]),
                taskFilter: Optional(OrdersForProvidersTaskFilter(
                    actions: Optional([
                        ActionsItem.chrtGroundProviderTaskActionEnum1(
                            ChrtGroundProviderTaskActionEnum1.chrtGroundProviderPickup
                        )
                    ]),
                    geoCircle: Optional(OrdersForProvidersGeoCircle(
                        latitude: 1.1,
                        longitude: 1.1,
                        radiusMeters: 1.1
                    )),
                    plannedWindow: Optional(OrdersForProvidersPlannedWindowFilter(
                        endOffsetSeconds: 1,
                        mode: OrdersForProvidersPlannedWindowMode.overlaps,
                        startOffsetSeconds: 1
                    )),
                    recordedEvent: Optional(OrdersForProvidersTaskEventFilter(
                        endOffsetSeconds: 1,
                        event: OrdersForProvidersTaskEvent.draftStarted,
                        startOffsetSeconds: 1
                    )),
                    statuses: Optional([
                        TaskStatusEnum1.draft
                    ])
                ))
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
                      "executor_department_ids": [
                        "executor_department_ids"
                      ],
                      "executor_labels": [
                        "executor_labels"
                      ],
                      "executor_org_id": "executor_org_id",
                      "executor_task_group_statuses": [
                        "draft"
                      ],
                      "has_invoice": true,
                      "off_chrt_executor_org_data_id": "off_chrt_executor_org_data_id",
                      "off_chrt_shipper_org_data_id": "off_chrt_shipper_org_data_id",
                      "order_classification_by_task_group_type": [
                        "chrt_ground_provider"
                      ],
                      "order_ids": [
                        "order_ids"
                      ],
                      "order_statuses": [
                        "draft"
                      ],
                      "provider_role": "coordinator",
                      "service_lines": [
                        "on_demand"
                      ],
                      "shipper_org_id": "shipper_org_id",
                      "time_range": {
                        "field": "draft_started_at_timestamp"
                      }
                    },
                    "page": 1,
                    "page_size": 1,
                    "search": {
                      "target": "order_references",
                      "text": "text"
                    },
                    "sort": [
                      {}
                    ],
                    "task_filter": {
                      "actions": [
                        "chrt_ground_provider__pickup"
                      ],
                      "geo_circle": {
                        "latitude": 1.1,
                        "longitude": 1.1,
                        "radius_meters": 1.1
                      },
                      "planned_window": {
                        "end_offset_seconds": 1,
                        "mode": "overlaps",
                        "start_offset_seconds": 1
                      },
                      "recorded_event": {
                        "end_offset_seconds": 1,
                        "event": "draft_started",
                        "start_offset_seconds": 1
                      },
                      "statuses": [
                        "draft"
                      ]
                    }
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
            query: OrdersForProvidersTableReq(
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
                    executorDepartmentIds: Optional([
                        "executor_department_ids"
                    ]),
                    executorLabels: Optional([
                        "executor_labels"
                    ]),
                    executorOrgId: Optional("executor_org_id"),
                    executorTaskGroupStatuses: Optional([
                        TaskGroupStatusEnum1.draft
                    ]),
                    hasInvoice: Optional(true),
                    offChrtExecutorOrgDataId: Optional("off_chrt_executor_org_data_id"),
                    offChrtShipperOrgDataId: Optional("off_chrt_shipper_org_data_id"),
                    orderClassificationByTaskGroupType: Optional([
                        TaskGroupTypeEnum1.chrtGroundProvider
                    ]),
                    orderIds: Optional([
                        "order_ids"
                    ]),
                    orderStatuses: Optional([
                        OrderStatusEnum1.draft
                    ]),
                    providerRole: Optional(OrderProviderRoleEnum.coordinator),
                    serviceLines: Optional([
                        ServiceLineEnum.onDemand
                    ]),
                    shipperOrgId: Optional("shipper_org_id"),
                    timeRange: Optional(OrdersForProvidersOrderTimeRange(
                        field: OrdersForProvidersOrderTimestampField.draftStartedAtTimestamp
                    ))
                )),
                page: Optional(1),
                pageSize: Optional(1),
                search: Optional(OrdersForProvidersSearch(
                    target: OrdersForProvidersSearchTarget.orderReferences,
                    text: "text"
                )),
                sort: Optional([
                    OrdersForProvidersSort(

                    )
                ]),
                taskFilter: Optional(OrdersForProvidersTaskFilter(
                    actions: Optional([
                        ActionsItem.chrtGroundProviderTaskActionEnum1(
                            ChrtGroundProviderTaskActionEnum1.chrtGroundProviderPickup
                        )
                    ]),
                    geoCircle: Optional(OrdersForProvidersGeoCircle(
                        latitude: 1.1,
                        longitude: 1.1,
                        radiusMeters: 1.1
                    )),
                    plannedWindow: Optional(OrdersForProvidersPlannedWindowFilter(
                        endOffsetSeconds: 1,
                        mode: OrdersForProvidersPlannedWindowMode.overlaps,
                        startOffsetSeconds: 1
                    )),
                    recordedEvent: Optional(OrdersForProvidersTaskEventFilter(
                        endOffsetSeconds: 1,
                        event: OrdersForProvidersTaskEvent.draftStarted,
                        startOffsetSeconds: 1
                    )),
                    statuses: Optional([
                        TaskStatusEnum1.draft
                    ])
                ))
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