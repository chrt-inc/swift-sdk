import Foundation
import Testing
import Chrt

@Suite("ShippingOrdersClient Wire Tests") struct ShippingOrdersClientWireTests {
    @Test func assignV11() async throws -> Void {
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
        let response = try await client.shipping.orders.assignV1(
            orderId: "order_id",
            request: .init(operatorUserIds: [
                "operator_user_ids"
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func cancelV11() async throws -> Void {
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
        let response = try await client.shipping.orders.cancelV1(
            orderId: "order_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func cancelManyV11() async throws -> Void {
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
        let response = try await client.shipping.orders.cancelManyV1(
            request: .init(orderIds: [
                "order_ids"
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func addCoordinatorTaskListToApplyAtOrderStagingV11() async throws -> Void {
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
        let response = try await client.shipping.orders.addCoordinatorTaskListToApplyAtOrderStagingV1(
            orderId: "order_id",
            taskListId: "task_list_id",
            departmentId: "department_id",
            entryTag: "entry_tag",
            request: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func removeCoordinatorTaskListToApplyAtOrderStagingV11() async throws -> Void {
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
        let response = try await client.shipping.orders.removeCoordinatorTaskListToApplyAtOrderStagingV1(
            orderId: "order_id",
            taskListId: "task_list_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteDraftV11() async throws -> Void {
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
        let response = try await client.shipping.orders.deleteDraftV1(
            orderId: "order_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteManyDraftsV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "deleted_order_ids": [
                    "deleted_order_ids"
                  ]
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OrdersDeleteManyDraftsRes(
            deletedOrderIds: [
                "deleted_order_ids"
            ]
        )
        let response = try await client.shipping.orders.deleteManyDraftsV1(
            request: .init(orderIds: [
                "order_ids"
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func facetsListV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "coordinator_assigned_user_ids": [
                    {
                      "name": "name",
                      "order_count": 1,
                      "value": "value"
                    }
                  ],
                  "coordinator_labels": [
                    {
                      "order_count": 1,
                      "value": "value"
                    }
                  ],
                  "executor_labels": [
                    {
                      "order_count": 1,
                      "value": "value"
                    }
                  ],
                  "executor_task_group_statuses": [
                    {
                      "order_count": 1,
                      "value": "draft"
                    }
                  ],
                  "order_classification_by_task_group_type": [
                    {
                      "order_count": 1,
                      "value": "chrt_ground_provider"
                    }
                  ],
                  "order_statuses": [
                    {
                      "order_count": 1,
                      "value": "draft"
                    }
                  ],
                  "service_lines": [
                    {
                      "order_count": 1,
                      "value": "on_demand"
                    }
                  ],
                  "shippers": [
                    {
                      "name": "name",
                      "order_count": 1,
                      "value": {}
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OrdersFacetsListRes(
            coordinatorAssignedUserIds: [
                CoordinatorAssignedUserFacetCount(
                    name: Optional("name"),
                    orderCount: 1,
                    value: "value"
                )
            ],
            coordinatorLabels: [
                LabelFacetCount(
                    orderCount: 1,
                    value: "value"
                )
            ],
            executorLabels: [
                LabelFacetCount(
                    orderCount: 1,
                    value: "value"
                )
            ],
            executorTaskGroupStatuses: [
                TaskGroupStatusFacetCount(
                    orderCount: 1,
                    value: TaskGroupStatusEnum1.draft
                )
            ],
            orderClassificationByTaskGroupType: [
                TaskGroupTypeFacetCount(
                    orderCount: 1,
                    value: TaskGroupTypeEnum1.chrtGroundProvider
                )
            ],
            orderStatuses: [
                OrderStatusFacetCount(
                    orderCount: 1,
                    value: OrderStatusEnum1.draft
                )
            ],
            serviceLines: [
                ServiceLineFacetCount(
                    orderCount: 1,
                    value: ServiceLineEnum.onDemand
                )
            ],
            shippers: [
                ShipperFacetCount(
                    name: Optional("name"),
                    orderCount: 1,
                    value: OrdersForProvidersPartyRef(

                    )
                )
            ]
        )
        let response = try await client.shipping.orders.facetsListV1(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func getFeedbackV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "issues": [
                    {
                      "code": "duplicate_cargo_key",
                      "message": "message",
                      "severity": "error",
                      "suggestion": "suggestion"
                    }
                  ],
                  "ready_to_stage": true
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OrderFeedbackRes(
            issues: Optional([
                OrderFeedbackIssue(
                    code: OrderFeedbackCodeEnum.duplicateCargoKey,
                    message: "message",
                    severity: OrderFeedbackSeverityEnum.error,
                    suggestion: Optional("suggestion")
                )
            ]),
            readyToStage: true
        )
        let response = try await client.shipping.orders.getFeedbackV1(
            orderId: "order_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func searchV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "items": [
                    {
                      "awb_numbers": [
                        "awb_numbers"
                      ],
                      "off_chrt_reference_id": "off_chrt_reference_id",
                      "order_id": "order_id",
                      "short_id": "1234-5678",
                      "status": "draft"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OrdersSearchRes(
            items: [
                OrderSearchResult(
                    awbNumbers: Optional([
                        "awb_numbers"
                    ]),
                    offChrtReferenceId: Optional("off_chrt_reference_id"),
                    orderId: "order_id",
                    shortId: "1234-5678",
                    status: Optional(OrderStatusEnum1.draft)
                )
            ]
        )
        let response = try await client.shipping.orders.searchV1(
            query: "query",
            limit: 1,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func stageV11() async throws -> Void {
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
        let response = try await client.shipping.orders.stageV1(
            orderId: "order_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getSuggestedDepartmentV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                "string"
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Optional("string")
        let response = try await client.shipping.orders.getSuggestedDepartmentV1(
            orderId: "order_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func tableSuggestV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "coordinator_labels": [
                    {
                      "order_count": 1,
                      "value": "value"
                    }
                  ],
                  "executor_labels": [
                    {
                      "order_count": 1,
                      "value": "value"
                    }
                  ],
                  "flight": {
                    "departure_end_offset_seconds": 1,
                    "departure_start_offset_seconds": 1,
                    "destination_iata": "destination_iata",
                    "flight_number": "flight_number",
                    "origin_iata": "origin_iata"
                  },
                  "orders": [
                    {
                      "awb_numbers": [
                        "awb_numbers"
                      ],
                      "off_chrt_reference_id": "off_chrt_reference_id",
                      "order_id": "order_id",
                      "short_id": "1234-5678",
                      "status": "draft"
                    }
                  ],
                  "reference_text": "reference_text",
                  "stops": [
                    {
                      "geo_circle": {
                        "latitude": 1.1,
                        "longitude": 1.1,
                        "radius_meters": 1.1
                      },
                      "location_address": "location_address",
                      "location_name": "location_name",
                      "stop_count": 1
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OrdersTableSuggestRes(
            coordinatorLabels: [
                LabelFacetCount(
                    orderCount: 1,
                    value: "value"
                )
            ],
            executorLabels: [
                LabelFacetCount(
                    orderCount: 1,
                    value: "value"
                )
            ],
            flight: Optional(OrdersForProvidersFlightFilter(
                departureEndOffsetSeconds: Optional(1),
                departureStartOffsetSeconds: Optional(1),
                destinationIata: Optional("destination_iata"),
                flightNumber: Optional("flight_number"),
                originIata: Optional("origin_iata")
            )),
            orders: [
                OrdersTableSuggestOrder(
                    awbNumbers: Optional([
                        "awb_numbers"
                    ]),
                    offChrtReferenceId: Optional("off_chrt_reference_id"),
                    orderId: "order_id",
                    shortId: "1234-5678",
                    status: Optional(OrderStatusEnum1.draft)
                )
            ],
            referenceText: Optional("reference_text"),
            stops: [
                OrdersTableSuggestStop(
                    geoCircle: OrdersForProvidersGeoCircle(
                        latitude: 1.1,
                        longitude: 1.1,
                        radiusMeters: 1.1
                    ),
                    locationAddress: Optional("location_address"),
                    locationName: Optional("location_name"),
                    stopCount: 1
                )
            ]
        )
        let response = try await client.shipping.orders.tableSuggestV1(
            query: "query",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func taskGroupOrderingV11() async throws -> Void {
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
        let response = try await client.shipping.orders.taskGroupOrderingV1(
            orderId: "order_id",
            request: .init(taskGroupIds: [
                "task_group_ids"
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func unassignV11() async throws -> Void {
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
        let response = try await client.shipping.orders.unassignV1(
            orderId: "order_id",
            request: .init(operatorUserIds: [
                "operator_user_ids"
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func undoCancelV11() async throws -> Void {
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
        let response = try await client.shipping.orders.undoCancelV1(
            orderId: "order_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateDepartmentsV11() async throws -> Void {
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
        let response = try await client.shipping.orders.updateDepartmentsV1(
            orderId: "order_id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateDraftV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "coordinator_org_id": "coordinator_org_id",
                  "off_chrt_shipper_org_data_id": "off_chrt_shipper_org_data_id",
                  "order_id": "order_id",
                  "order_short_id": "1234-5678",
                  "service_line": "on_demand",
                  "shipper_org_id": "shipper_org_id"
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OrdersUpdateDraftRes(
            coordinatorOrgId: Optional("coordinator_org_id"),
            offChrtShipperOrgDataId: Optional("off_chrt_shipper_org_data_id"),
            orderId: "order_id",
            orderShortId: "1234-5678",
            serviceLine: ServiceLineEnum.onDemand,
            shipperOrgId: Optional("shipper_org_id")
        )
        let response = try await client.shipping.orders.updateDraftV1(
            orderId: "order_id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateLabelsV11() async throws -> Void {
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
        let response = try await client.shipping.orders.updateLabelsV1(
            orderId: "order_id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateOffChrtReferenceIdV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "off_chrt_reference_id": "off_chrt_reference_id"
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OrdersUpdateOffChrtReferenceIdRes(
            offChrtReferenceId: Optional("off_chrt_reference_id")
        )
        let response = try await client.shipping.orders.updateOffChrtReferenceIdV1(
            orderId: "order_id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateShipperAccountV11() async throws -> Void {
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
        let response = try await client.shipping.orders.updateShipperAccountV1(
            orderId: "order_id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func validateDraftV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "is_valid": true,
                  "issues": [
                    {
                      "requirement_key": "requirement_key"
                    }
                  ],
                  "requirements": {
                    "all_entities_are_draft": true,
                    "at_least_one_task_has_time_window": true,
                    "cargos_have_valid_lifecycle": true,
                    "coordinator_shipper_account_matches_order": true,
                    "order_has_coordinator": true,
                    "order_has_shipper": true,
                    "order_has_task_groups": true,
                    "task_groups_have_valid_task_sequence": true,
                    "task_groups_have_valid_tasks": true,
                    "tasks_have_valid_actions": true,
                    "tasks_have_valid_cargo": true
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
        let expectedResponse = OrderDraftValidationResult(
            isValid: true,
            issues: Optional([
                ValidationIssue(
                    requirementKey: "requirement_key"
                )
            ]),
            requirements: OrderDraftValidationRequirements(
                allEntitiesAreDraft: Optional(true),
                atLeastOneTaskHasTimeWindow: Optional(true),
                cargosHaveValidLifecycle: Optional(true),
                coordinatorShipperAccountMatchesOrder: Optional(true),
                orderHasCoordinator: Optional(true),
                orderHasShipper: Optional(true),
                orderHasTaskGroups: Optional(true),
                taskGroupsHaveValidTaskSequence: Optional(true),
                taskGroupsHaveValidTasks: Optional(true),
                tasksHaveValidActions: Optional(true),
                tasksHaveValidCargo: Optional(true)
            )
        )
        let response = try await client.shipping.orders.validateDraftV1(
            orderId: "order_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}