import Foundation
import Testing
import Chrt

@Suite("OrderTemplatesNewClient Wire Tests") struct OrderTemplatesNewClientWireTests {
    @Test func postArchiveV11() async throws -> Void {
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
        let response = try await client.shipping.orderTemplatesNew.postArchiveV1(
            orderTemplateId: "order_template_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func putReplaceCoreV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "_id": "_id",
                  "archived_at_timestamp": "2024-01-15T09:30:00Z",
                  "cargos": [
                    {
                      "awb_number": "awb_number",
                      "cargo_key": "cargo_key",
                      "cargo_type": "spare_parts",
                      "description": "description",
                      "height_inches": 1.1,
                      "length_inches": 1.1,
                      "quantity": 1,
                      "schema_version": 1,
                      "special_handling_codes": [
                        "ACT"
                      ],
                      "stackable": true,
                      "turnable": true,
                      "weight_per_piece_pounds": 1.1,
                      "width_inches": 1.1
                    }
                  ],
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
                  "coordinator_shipper_account_id": "coordinator_shipper_account_id",
                  "created_at_timestamp": "2024-01-15T09:30:00Z",
                  "description": "description",
                  "enabled_surcharge_types": [
                    "equipment"
                  ],
                  "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                  "last_used_at_timestamp": "2024-01-15T09:30:00Z",
                  "name": "name",
                  "notification_intents_ad_hoc": [
                    {
                      "contact_id": "contact_id",
                      "email_events": [
                        "shipping.order.staged"
                      ],
                      "push_events": [
                        "shipping.order.staged"
                      ],
                      "schema_version": 1,
                      "sms_events": [
                        "shipping.order.staged"
                      ]
                    }
                  ],
                  "off_chrt_reference_id": "off_chrt_reference_id",
                  "off_chrt_shipper_org_data_id": "off_chrt_shipper_org_data_id",
                  "owned_by_org_id": "owned_by_org_id",
                  "owned_by_user_id": "owned_by_user_id",
                  "schema_version": 1,
                  "service_line": "on_demand",
                  "shipper_org_id": "shipper_org_id",
                  "task_groups": [
                    {
                      "coordinator_setup_notes": "coordinator_setup_notes",
                      "driver_id": "driver_id",
                      "executor_assigned_user_ids": [
                        "executor_assigned_user_ids"
                      ],
                      "executor_org_id": "executor_org_id",
                      "off_chrt_executor_org_data_id": "off_chrt_executor_org_data_id",
                      "rate_sheet_selections": [
                        {
                          "billing_type": "billed",
                          "relationship_type": "receivable"
                        }
                      ],
                      "task_group_key": "task_group_key",
                      "task_group_type": "chrt_ground_provider",
                      "tasks": [
                        {
                          "datetime_windows_dateparser_str": [
                            {
                              "time_zone_name": "America/New_York"
                            }
                          ],
                          "task_key": "task_key"
                        }
                      ],
                      "vehicle_type": "sedan"
                    }
                  ],
                  "task_lists_to_apply_at_order_creation": [
                    {
                      "department_id": "department_id",
                      "entry_tag": "entry_tag",
                      "initial_deadline_timestamp": "2024-01-15T09:30:00Z",
                      "task_list_id": "task_list_id"
                    }
                  ],
                  "task_lists_to_apply_at_order_staging": [
                    {
                      "department_id": "department_id",
                      "entry_tag": "entry_tag",
                      "initial_deadline_timestamp": "2024-01-15T09:30:00Z",
                      "task_list_id": "task_list_id"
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
        let expectedResponse = OrderTemplateNew1(
            id: "_id",
            archivedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            cargos: Optional([
                OrderTemplateNewCargo1(
                    awbNumber: Optional("awb_number"),
                    cargoKey: "cargo_key",
                    cargoType: CargoTypeEnum1.spareParts,
                    description: Optional("description"),
                    heightInches: Optional(1.1),
                    lengthInches: Optional(1.1),
                    quantity: Optional(1),
                    schemaVersion: Optional(1),
                    specialHandlingCodes: Optional([
                        SpecialHandlingCodeEnum1.act
                    ]),
                    stackable: Optional(true),
                    turnable: Optional(true),
                    weightPerPiecePounds: Optional(1.1),
                    widthInches: Optional(1.1)
                )
            ]),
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
            coordinatorShipperAccountId: Optional("coordinator_shipper_account_id"),
            createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            description: Optional("description"),
            enabledSurchargeTypes: Optional([
                OrderBillingSurchargeTypeEnum1.equipment
            ]),
            lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            lastUsedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            name: "name",
            notificationIntentsAdHoc: Optional([
                OrderTemplateNewNotificationIntentAdHoc1(
                    contactId: "contact_id",
                    emailEvents: Optional([
                        NotificationEventsForAdHocEnum.shippingOrderStaged
                    ]),
                    pushEvents: Optional([
                        NotificationEventsForAdHocEnum.shippingOrderStaged
                    ]),
                    schemaVersion: Optional(1),
                    smsEvents: Optional([
                        NotificationEventsForAdHocEnum.shippingOrderStaged
                    ])
                )
            ]),
            offChrtReferenceId: Optional("off_chrt_reference_id"),
            offChrtShipperOrgDataId: Optional("off_chrt_shipper_org_data_id"),
            ownedByOrgId: "owned_by_org_id",
            ownedByUserId: "owned_by_user_id",
            schemaVersion: 1,
            serviceLine: Optional(ServiceLineEnum.onDemand),
            shipperOrgId: Optional("shipper_org_id"),
            taskGroups: Optional([
                OrderTemplateNewTaskGroup1(
                    coordinatorSetupNotes: Optional("coordinator_setup_notes"),
                    driverId: Optional("driver_id"),
                    executorAssignedUserIds: Optional([
                        "executor_assigned_user_ids"
                    ]),
                    executorOrgId: Optional("executor_org_id"),
                    offChrtExecutorOrgDataId: Optional("off_chrt_executor_org_data_id"),
                    rateSheetSelections: Optional([
                        OrderTemplateNewRateSheetSelection1(
                            billingType: RateSheetBillingTypeEnum1.billed,
                            relationshipType: BillingRelationshipTypeEnum1.receivable
                        )
                    ]),
                    taskGroupKey: "task_group_key",
                    taskGroupType: TaskGroupTypeEnum1.chrtGroundProvider,
                    tasks: Optional([
                        OrderTemplateNewTask1(
                            datetimeWindowsDateparserStr: Optional([
                                OrderTemplateNewDateTimeWindow1(
                                    timeZoneName: "America/New_York"
                                )
                            ]),
                            taskKey: "task_key"
                        )
                    ]),
                    vehicleType: Optional(VehicleTypeEnum.sedan)
                )
            ]),
            taskListsToApplyAtOrderCreation: Optional([
                TaskListToApplyToOrder1(
                    departmentId: Optional("department_id"),
                    entryTag: Optional("entry_tag"),
                    initialDeadlineTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    taskListId: "task_list_id"
                )
            ]),
            taskListsToApplyAtOrderStaging: Optional([
                TaskListToApplyToOrder1(
                    departmentId: Optional("department_id"),
                    entryTag: Optional("entry_tag"),
                    initialDeadlineTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    taskListId: "task_list_id"
                )
            ])
        )
        let response = try await client.shipping.orderTemplatesNew.putReplaceCoreV1(
            orderTemplateId: "order_template_id",
            request: OrderTemplateNewCore1(
                schemaVersion: 1
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func resolveDateparserV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "anchor_timestamp": "2024-01-15T09:30:00Z",
                  "dateparser_str": "dateparser_str",
                  "dateparser_str_has_time_zone": true,
                  "resolved_to_timestamp": "2024-01-15T09:30:00Z",
                  "time_zone_name": "America/New_York"
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OrderTemplateNewDateparserResolveRes(
            anchorTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            dateparserStr: "dateparser_str",
            dateparserStrHasTimeZone: true,
            resolvedToTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            timeZoneName: "America/New_York"
        )
        let response = try await client.shipping.orderTemplatesNew.resolveDateparserV1(
            request: .init(
                dateparserStr: "dateparser_str",
                timeZoneName: "America/New_York"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func postFeedbackV11() async throws -> Void {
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
                  "ready_to_create": true,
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
        let expectedResponse = OrderTemplateFeedbackRes(
            issues: Optional([
                OrderTemplateFeedbackIssue(
                    code: OrderFeedbackCodeEnum.duplicateCargoKey,
                    message: "message",
                    severity: OrderFeedbackSeverityEnum.error,
                    suggestion: Optional("suggestion")
                )
            ]),
            readyToCreate: true,
            readyToStage: true
        )
        let response = try await client.shipping.orderTemplatesNew.postFeedbackV1(
            request: .init(orderTemplateNewCore: OrderTemplateNewCore1(
                schemaVersion: 1
            )),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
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
                  "ready_to_create": true,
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
        let expectedResponse = OrderTemplateFeedbackRes(
            issues: Optional([
                OrderTemplateFeedbackIssue(
                    code: OrderFeedbackCodeEnum.duplicateCargoKey,
                    message: "message",
                    severity: OrderFeedbackSeverityEnum.error,
                    suggestion: Optional("suggestion")
                )
            ]),
            readyToCreate: true,
            readyToStage: true
        )
        let response = try await client.shipping.orderTemplatesNew.getFeedbackV1(
            orderTemplateId: "order_template_id",
            anchorTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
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
                      "archived_at_timestamp": "2024-01-15T09:30:00Z",
                      "cargos": [
                        {
                          "cargo_key": "cargo_key",
                          "cargo_type": "spare_parts"
                        }
                      ],
                      "coordinator_assigned_user_ids": [
                        "coordinator_assigned_user_ids"
                      ],
                      "coordinator_department_ids": [
                        "coordinator_department_ids"
                      ],
                      "coordinator_departments": [
                        {
                          "_id": "_id",
                          "created_at": "2024-01-15T09:30:00Z",
                          "created_by_user_id": "created_by_user_id",
                          "department_type": "aerospace",
                          "name": "name",
                          "org_id": "org_id",
                          "schema_version": 1,
                          "short_id": "123-456"
                        }
                      ],
                      "coordinator_labels": [
                        "coordinator_labels"
                      ],
                      "coordinator_org": {
                        "_id": "_id",
                        "name": "name",
                        "org_id": "org_id",
                        "org_type": "provider",
                        "schema_version": 1
                      },
                      "coordinator_org_id": "coordinator_org_id",
                      "coordinator_shipper_account": {
                        "_id": "_id",
                        "created_by_org_id": "created_by_org_id",
                        "created_by_user_id": "created_by_user_id",
                        "name": "name",
                        "schema_version": 1
                      },
                      "coordinator_shipper_account_id": "coordinator_shipper_account_id",
                      "created_at_timestamp": "2024-01-15T09:30:00Z",
                      "description": "description",
                      "enabled_surcharge_types": [
                        "equipment"
                      ],
                      "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                      "last_used_at_timestamp": "2024-01-15T09:30:00Z",
                      "name": "name",
                      "notification_intents_ad_hoc": [
                        {
                          "contact_id": "contact_id"
                        }
                      ],
                      "off_chrt_reference_id": "off_chrt_reference_id",
                      "off_chrt_shipper_org": {
                        "_id": "_id",
                        "created_by_user_id": "created_by_user_id",
                        "name": "name",
                        "org_type": "provider",
                        "owned_by_org_id": "owned_by_org_id",
                        "schema_version": 1
                      },
                      "off_chrt_shipper_org_data_id": "off_chrt_shipper_org_data_id",
                      "owned_by_org_id": "owned_by_org_id",
                      "owned_by_user_id": "owned_by_user_id",
                      "schema_version": 1,
                      "service_line": "on_demand",
                      "shipper_org": {
                        "_id": "_id",
                        "name": "name",
                        "org_id": "org_id",
                        "org_type": "provider",
                        "schema_version": 1
                      },
                      "shipper_org_id": "shipper_org_id",
                      "task_groups": [
                        {
                          "task_group_key": "task_group_key",
                          "task_group_type": "chrt_ground_provider",
                          "tasks": [
                            {
                              "datetime_windows_dateparser_str": [
                                {
                                  "time_zone_name": "America/New_York"
                                }
                              ],
                              "task_key": "task_key"
                            }
                          ]
                        }
                      ],
                      "task_groups_expanded": [
                        {
                          "task_group": {
                            "task_group_key": "task_group_key",
                            "task_group_type": "chrt_ground_provider",
                            "tasks": [
                              {
                                "datetime_windows_dateparser_str": [
                                  {
                                    "time_zone_name": "America/New_York"
                                  }
                                ],
                                "task_key": "task_key"
                              }
                            ]
                          }
                        }
                      ],
                      "task_lists_to_apply_at_order_creation": [
                        {
                          "task_list_id": "task_list_id"
                        }
                      ],
                      "task_lists_to_apply_at_order_staging": [
                        {
                          "task_list_id": "task_list_id"
                        }
                      ]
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
        let expectedResponse = OrderTemplateNewListRes(
            items: [
                OrderTemplateNewExpanded1(
                    id: "_id",
                    archivedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    cargos: Optional([
                        OrderTemplateNewCargo1(
                            cargoKey: "cargo_key",
                            cargoType: CargoTypeEnum1.spareParts
                        )
                    ]),
                    coordinatorAssignedUserIds: Optional([
                        "coordinator_assigned_user_ids"
                    ]),
                    coordinatorDepartmentIds: Optional([
                        "coordinator_department_ids"
                    ]),
                    coordinatorDepartments: Optional([
                        Department1(
                            id: "_id",
                            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                            createdByUserId: "created_by_user_id",
                            departmentType: DepartmentTypeEnum.aerospace,
                            name: "name",
                            orgId: "org_id",
                            schemaVersion: 1,
                            shortId: "123-456"
                        )
                    ]),
                    coordinatorLabels: Optional([
                        "coordinator_labels"
                    ]),
                    coordinatorOrg: Optional(OrgPublicData1(
                        id: "_id",
                        name: "name",
                        orgId: "org_id",
                        orgType: OrgTypeEnum.provider,
                        schemaVersion: 1
                    )),
                    coordinatorOrgId: Optional("coordinator_org_id"),
                    coordinatorShipperAccount: Optional(Account1(
                        id: "_id",
                        createdByOrgId: "created_by_org_id",
                        createdByUserId: "created_by_user_id",
                        name: "name",
                        schemaVersion: 1
                    )),
                    coordinatorShipperAccountId: Optional("coordinator_shipper_account_id"),
                    createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    description: Optional("description"),
                    enabledSurchargeTypes: Optional([
                        OrderBillingSurchargeTypeEnum1.equipment
                    ]),
                    lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    lastUsedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    name: "name",
                    notificationIntentsAdHoc: Optional([
                        OrderTemplateNewNotificationIntentAdHoc1(
                            contactId: "contact_id"
                        )
                    ]),
                    offChrtReferenceId: Optional("off_chrt_reference_id"),
                    offChrtShipperOrg: Optional(OffChrtOrgData1(
                        id: "_id",
                        createdByUserId: "created_by_user_id",
                        name: "name",
                        orgType: OrgTypeEnum.provider,
                        ownedByOrgId: "owned_by_org_id",
                        schemaVersion: 1
                    )),
                    offChrtShipperOrgDataId: Optional("off_chrt_shipper_org_data_id"),
                    ownedByOrgId: "owned_by_org_id",
                    ownedByUserId: "owned_by_user_id",
                    schemaVersion: 1,
                    serviceLine: Optional(ServiceLineEnum.onDemand),
                    shipperOrg: Optional(OrgPublicData1(
                        id: "_id",
                        name: "name",
                        orgId: "org_id",
                        orgType: OrgTypeEnum.provider,
                        schemaVersion: 1
                    )),
                    shipperOrgId: Optional("shipper_org_id"),
                    taskGroups: Optional([
                        OrderTemplateNewTaskGroup1(
                            taskGroupKey: "task_group_key",
                            taskGroupType: TaskGroupTypeEnum1.chrtGroundProvider,
                            tasks: Optional([
                                OrderTemplateNewTask1(
                                    datetimeWindowsDateparserStr: Optional([
                                        OrderTemplateNewDateTimeWindow1(
                                            timeZoneName: "America/New_York"
                                        )
                                    ]),
                                    taskKey: "task_key"
                                )
                            ])
                        )
                    ]),
                    taskGroupsExpanded: Optional([
                        OrderTemplateNewTaskGroupExpanded1(
                            taskGroup: OrderTemplateNewTaskGroup1(
                                taskGroupKey: "task_group_key",
                                taskGroupType: TaskGroupTypeEnum1.chrtGroundProvider,
                                tasks: Optional([
                                    OrderTemplateNewTask1(
                                        datetimeWindowsDateparserStr: Optional([
                                            OrderTemplateNewDateTimeWindow1(
                                                timeZoneName: "America/New_York"
                                            )
                                        ]),
                                        taskKey: "task_key"
                                    )
                                ])
                            )
                        )
                    ]),
                    taskListsToApplyAtOrderCreation: Optional([
                        TaskListToApplyToOrder1(
                            taskListId: "task_list_id"
                        )
                    ]),
                    taskListsToApplyAtOrderStaging: Optional([
                        TaskListToApplyToOrder1(
                            taskListId: "task_list_id"
                        )
                    ])
                )
            ],
            totalCount: 1
        )
        let response = try await client.shipping.orderTemplatesNew.listV1(
            sortBy: .createdAtTimestamp,
            sortOrder: .asc,
            page: 1,
            pageSize: 1,
            search: "search",
            filterOrderTemplateNewIds: [
                "filter_order_template_new_ids"
            ],
            filterArchived: true,
            filterOwnedByUserId: "filter_owned_by_user_id",
            filterCoordinatorLabels: [
                "filter_coordinator_labels"
            ],
            filterExecutorOrgId: "filter_executor_org_id",
            filterOffChrtExecutorOrgDataId: "filter_off_chrt_executor_org_data_id",
            filterShipperOrgId: "filter_shipper_org_id",
            filterOffChrtShipperOrgDataId: "filter_off_chrt_shipper_org_data_id",
            filterCoordinatorShipperAccountIds: [
                "filter_coordinator_shipper_account_ids"
            ],
            filterCreatedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCreatedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterLastEditedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterLastEditedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterLastUsedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterLastUsedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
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
                    "type": "name",
                    "values": [
                      {
                        "order_template_new_ids": [
                          "order_template_new_ids"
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
            OrderTemplateNewTypeaheadResult(
                type: .name,
                values: [
                    OrderTemplateNewTypeaheadValue(
                        orderTemplateNewIds: [
                            "order_template_new_ids"
                        ],
                        value: "value"
                    )
                ]
            )
        ]
        let response = try await client.shipping.orderTemplatesNew.typeaheadV1(
            query: "query",
            limit: 1,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func postUnarchiveV11() async throws -> Void {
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
        let response = try await client.shipping.orderTemplatesNew.postUnarchiveV1(
            orderTemplateId: "order_template_id",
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
                  "archived_at_timestamp": "2024-01-15T09:30:00Z",
                  "cargos": [
                    {
                      "awb_number": "awb_number",
                      "cargo_key": "cargo_key",
                      "cargo_type": "spare_parts",
                      "description": "description",
                      "height_inches": 1.1,
                      "length_inches": 1.1,
                      "quantity": 1,
                      "schema_version": 1,
                      "special_handling_codes": [
                        "ACT"
                      ],
                      "stackable": true,
                      "turnable": true,
                      "weight_per_piece_pounds": 1.1,
                      "width_inches": 1.1
                    }
                  ],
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
                  "coordinator_shipper_account_id": "coordinator_shipper_account_id",
                  "created_at_timestamp": "2024-01-15T09:30:00Z",
                  "description": "description",
                  "enabled_surcharge_types": [
                    "equipment"
                  ],
                  "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                  "last_used_at_timestamp": "2024-01-15T09:30:00Z",
                  "name": "name",
                  "notification_intents_ad_hoc": [
                    {
                      "contact_id": "contact_id",
                      "email_events": [
                        "shipping.order.staged"
                      ],
                      "push_events": [
                        "shipping.order.staged"
                      ],
                      "schema_version": 1,
                      "sms_events": [
                        "shipping.order.staged"
                      ]
                    }
                  ],
                  "off_chrt_reference_id": "off_chrt_reference_id",
                  "off_chrt_shipper_org_data_id": "off_chrt_shipper_org_data_id",
                  "owned_by_org_id": "owned_by_org_id",
                  "owned_by_user_id": "owned_by_user_id",
                  "schema_version": 1,
                  "service_line": "on_demand",
                  "shipper_org_id": "shipper_org_id",
                  "task_groups": [
                    {
                      "coordinator_setup_notes": "coordinator_setup_notes",
                      "driver_id": "driver_id",
                      "executor_assigned_user_ids": [
                        "executor_assigned_user_ids"
                      ],
                      "executor_org_id": "executor_org_id",
                      "off_chrt_executor_org_data_id": "off_chrt_executor_org_data_id",
                      "rate_sheet_selections": [
                        {
                          "billing_type": "billed",
                          "relationship_type": "receivable"
                        }
                      ],
                      "task_group_key": "task_group_key",
                      "task_group_type": "chrt_ground_provider",
                      "tasks": [
                        {
                          "datetime_windows_dateparser_str": [
                            {
                              "time_zone_name": "America/New_York"
                            }
                          ],
                          "task_key": "task_key"
                        }
                      ],
                      "vehicle_type": "sedan"
                    }
                  ],
                  "task_lists_to_apply_at_order_creation": [
                    {
                      "department_id": "department_id",
                      "entry_tag": "entry_tag",
                      "initial_deadline_timestamp": "2024-01-15T09:30:00Z",
                      "task_list_id": "task_list_id"
                    }
                  ],
                  "task_lists_to_apply_at_order_staging": [
                    {
                      "department_id": "department_id",
                      "entry_tag": "entry_tag",
                      "initial_deadline_timestamp": "2024-01-15T09:30:00Z",
                      "task_list_id": "task_list_id"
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
        let expectedResponse = OrderTemplateNew1(
            id: "_id",
            archivedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            cargos: Optional([
                OrderTemplateNewCargo1(
                    awbNumber: Optional("awb_number"),
                    cargoKey: "cargo_key",
                    cargoType: CargoTypeEnum1.spareParts,
                    description: Optional("description"),
                    heightInches: Optional(1.1),
                    lengthInches: Optional(1.1),
                    quantity: Optional(1),
                    schemaVersion: Optional(1),
                    specialHandlingCodes: Optional([
                        SpecialHandlingCodeEnum1.act
                    ]),
                    stackable: Optional(true),
                    turnable: Optional(true),
                    weightPerPiecePounds: Optional(1.1),
                    widthInches: Optional(1.1)
                )
            ]),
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
            coordinatorShipperAccountId: Optional("coordinator_shipper_account_id"),
            createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            description: Optional("description"),
            enabledSurchargeTypes: Optional([
                OrderBillingSurchargeTypeEnum1.equipment
            ]),
            lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            lastUsedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            name: "name",
            notificationIntentsAdHoc: Optional([
                OrderTemplateNewNotificationIntentAdHoc1(
                    contactId: "contact_id",
                    emailEvents: Optional([
                        NotificationEventsForAdHocEnum.shippingOrderStaged
                    ]),
                    pushEvents: Optional([
                        NotificationEventsForAdHocEnum.shippingOrderStaged
                    ]),
                    schemaVersion: Optional(1),
                    smsEvents: Optional([
                        NotificationEventsForAdHocEnum.shippingOrderStaged
                    ])
                )
            ]),
            offChrtReferenceId: Optional("off_chrt_reference_id"),
            offChrtShipperOrgDataId: Optional("off_chrt_shipper_org_data_id"),
            ownedByOrgId: "owned_by_org_id",
            ownedByUserId: "owned_by_user_id",
            schemaVersion: 1,
            serviceLine: Optional(ServiceLineEnum.onDemand),
            shipperOrgId: Optional("shipper_org_id"),
            taskGroups: Optional([
                OrderTemplateNewTaskGroup1(
                    coordinatorSetupNotes: Optional("coordinator_setup_notes"),
                    driverId: Optional("driver_id"),
                    executorAssignedUserIds: Optional([
                        "executor_assigned_user_ids"
                    ]),
                    executorOrgId: Optional("executor_org_id"),
                    offChrtExecutorOrgDataId: Optional("off_chrt_executor_org_data_id"),
                    rateSheetSelections: Optional([
                        OrderTemplateNewRateSheetSelection1(
                            billingType: RateSheetBillingTypeEnum1.billed,
                            relationshipType: BillingRelationshipTypeEnum1.receivable
                        )
                    ]),
                    taskGroupKey: "task_group_key",
                    taskGroupType: TaskGroupTypeEnum1.chrtGroundProvider,
                    tasks: Optional([
                        OrderTemplateNewTask1(
                            datetimeWindowsDateparserStr: Optional([
                                OrderTemplateNewDateTimeWindow1(
                                    timeZoneName: "America/New_York"
                                )
                            ]),
                            taskKey: "task_key"
                        )
                    ]),
                    vehicleType: Optional(VehicleTypeEnum.sedan)
                )
            ]),
            taskListsToApplyAtOrderCreation: Optional([
                TaskListToApplyToOrder1(
                    departmentId: Optional("department_id"),
                    entryTag: Optional("entry_tag"),
                    initialDeadlineTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    taskListId: "task_list_id"
                )
            ]),
            taskListsToApplyAtOrderStaging: Optional([
                TaskListToApplyToOrder1(
                    departmentId: Optional("department_id"),
                    entryTag: Optional("entry_tag"),
                    initialDeadlineTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    taskListId: "task_list_id"
                )
            ])
        )
        let response = try await client.shipping.orderTemplatesNew.updateV1(
            orderTemplateId: "order_template_id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "_id": "_id",
                  "archived_at_timestamp": "2024-01-15T09:30:00Z",
                  "cargos": [
                    {
                      "awb_number": "awb_number",
                      "cargo_key": "cargo_key",
                      "cargo_type": "spare_parts",
                      "description": "description",
                      "height_inches": 1.1,
                      "length_inches": 1.1,
                      "quantity": 1,
                      "schema_version": 1,
                      "special_handling_codes": [
                        "ACT"
                      ],
                      "stackable": true,
                      "turnable": true,
                      "weight_per_piece_pounds": 1.1,
                      "width_inches": 1.1
                    }
                  ],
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
                  "coordinator_shipper_account_id": "coordinator_shipper_account_id",
                  "created_at_timestamp": "2024-01-15T09:30:00Z",
                  "description": "description",
                  "enabled_surcharge_types": [
                    "equipment"
                  ],
                  "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                  "last_used_at_timestamp": "2024-01-15T09:30:00Z",
                  "name": "name",
                  "notification_intents_ad_hoc": [
                    {
                      "contact_id": "contact_id",
                      "email_events": [
                        "shipping.order.staged"
                      ],
                      "push_events": [
                        "shipping.order.staged"
                      ],
                      "schema_version": 1,
                      "sms_events": [
                        "shipping.order.staged"
                      ]
                    }
                  ],
                  "off_chrt_reference_id": "off_chrt_reference_id",
                  "off_chrt_shipper_org_data_id": "off_chrt_shipper_org_data_id",
                  "owned_by_org_id": "owned_by_org_id",
                  "owned_by_user_id": "owned_by_user_id",
                  "schema_version": 1,
                  "service_line": "on_demand",
                  "shipper_org_id": "shipper_org_id",
                  "task_groups": [
                    {
                      "coordinator_setup_notes": "coordinator_setup_notes",
                      "driver_id": "driver_id",
                      "executor_assigned_user_ids": [
                        "executor_assigned_user_ids"
                      ],
                      "executor_org_id": "executor_org_id",
                      "off_chrt_executor_org_data_id": "off_chrt_executor_org_data_id",
                      "rate_sheet_selections": [
                        {
                          "billing_type": "billed",
                          "relationship_type": "receivable"
                        }
                      ],
                      "task_group_key": "task_group_key",
                      "task_group_type": "chrt_ground_provider",
                      "tasks": [
                        {
                          "datetime_windows_dateparser_str": [
                            {
                              "time_zone_name": "America/New_York"
                            }
                          ],
                          "task_key": "task_key"
                        }
                      ],
                      "vehicle_type": "sedan"
                    }
                  ],
                  "task_lists_to_apply_at_order_creation": [
                    {
                      "department_id": "department_id",
                      "entry_tag": "entry_tag",
                      "initial_deadline_timestamp": "2024-01-15T09:30:00Z",
                      "task_list_id": "task_list_id"
                    }
                  ],
                  "task_lists_to_apply_at_order_staging": [
                    {
                      "department_id": "department_id",
                      "entry_tag": "entry_tag",
                      "initial_deadline_timestamp": "2024-01-15T09:30:00Z",
                      "task_list_id": "task_list_id"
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
        let expectedResponse = OrderTemplateNew1(
            id: "_id",
            archivedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            cargos: Optional([
                OrderTemplateNewCargo1(
                    awbNumber: Optional("awb_number"),
                    cargoKey: "cargo_key",
                    cargoType: CargoTypeEnum1.spareParts,
                    description: Optional("description"),
                    heightInches: Optional(1.1),
                    lengthInches: Optional(1.1),
                    quantity: Optional(1),
                    schemaVersion: Optional(1),
                    specialHandlingCodes: Optional([
                        SpecialHandlingCodeEnum1.act
                    ]),
                    stackable: Optional(true),
                    turnable: Optional(true),
                    weightPerPiecePounds: Optional(1.1),
                    widthInches: Optional(1.1)
                )
            ]),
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
            coordinatorShipperAccountId: Optional("coordinator_shipper_account_id"),
            createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            description: Optional("description"),
            enabledSurchargeTypes: Optional([
                OrderBillingSurchargeTypeEnum1.equipment
            ]),
            lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            lastUsedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            name: "name",
            notificationIntentsAdHoc: Optional([
                OrderTemplateNewNotificationIntentAdHoc1(
                    contactId: "contact_id",
                    emailEvents: Optional([
                        NotificationEventsForAdHocEnum.shippingOrderStaged
                    ]),
                    pushEvents: Optional([
                        NotificationEventsForAdHocEnum.shippingOrderStaged
                    ]),
                    schemaVersion: Optional(1),
                    smsEvents: Optional([
                        NotificationEventsForAdHocEnum.shippingOrderStaged
                    ])
                )
            ]),
            offChrtReferenceId: Optional("off_chrt_reference_id"),
            offChrtShipperOrgDataId: Optional("off_chrt_shipper_org_data_id"),
            ownedByOrgId: "owned_by_org_id",
            ownedByUserId: "owned_by_user_id",
            schemaVersion: 1,
            serviceLine: Optional(ServiceLineEnum.onDemand),
            shipperOrgId: Optional("shipper_org_id"),
            taskGroups: Optional([
                OrderTemplateNewTaskGroup1(
                    coordinatorSetupNotes: Optional("coordinator_setup_notes"),
                    driverId: Optional("driver_id"),
                    executorAssignedUserIds: Optional([
                        "executor_assigned_user_ids"
                    ]),
                    executorOrgId: Optional("executor_org_id"),
                    offChrtExecutorOrgDataId: Optional("off_chrt_executor_org_data_id"),
                    rateSheetSelections: Optional([
                        OrderTemplateNewRateSheetSelection1(
                            billingType: RateSheetBillingTypeEnum1.billed,
                            relationshipType: BillingRelationshipTypeEnum1.receivable
                        )
                    ]),
                    taskGroupKey: "task_group_key",
                    taskGroupType: TaskGroupTypeEnum1.chrtGroundProvider,
                    tasks: Optional([
                        OrderTemplateNewTask1(
                            datetimeWindowsDateparserStr: Optional([
                                OrderTemplateNewDateTimeWindow1(
                                    timeZoneName: "America/New_York"
                                )
                            ]),
                            taskKey: "task_key"
                        )
                    ]),
                    vehicleType: Optional(VehicleTypeEnum.sedan)
                )
            ]),
            taskListsToApplyAtOrderCreation: Optional([
                TaskListToApplyToOrder1(
                    departmentId: Optional("department_id"),
                    entryTag: Optional("entry_tag"),
                    initialDeadlineTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    taskListId: "task_list_id"
                )
            ]),
            taskListsToApplyAtOrderStaging: Optional([
                TaskListToApplyToOrder1(
                    departmentId: Optional("department_id"),
                    entryTag: Optional("entry_tag"),
                    initialDeadlineTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    taskListId: "task_list_id"
                )
            ])
        )
        let response = try await client.shipping.orderTemplatesNew.createV1(
            request: .init(
                name: "name",
                schemaVersion: 1
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getByIdV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "allowed_actions": [
                    "readOrderForShipper"
                  ],
                  "order_template_new": {
                    "_id": "_id",
                    "archived_at_timestamp": "2024-01-15T09:30:00Z",
                    "cargos": [
                      {
                        "cargo_key": "cargo_key",
                        "cargo_type": "spare_parts"
                      }
                    ],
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
                    "coordinator_shipper_account_id": "coordinator_shipper_account_id",
                    "created_at_timestamp": "2024-01-15T09:30:00Z",
                    "description": "description",
                    "enabled_surcharge_types": [
                      "equipment"
                    ],
                    "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                    "last_used_at_timestamp": "2024-01-15T09:30:00Z",
                    "name": "name",
                    "notification_intents_ad_hoc": [
                      {
                        "contact_id": "contact_id"
                      }
                    ],
                    "off_chrt_reference_id": "off_chrt_reference_id",
                    "off_chrt_shipper_org_data_id": "off_chrt_shipper_org_data_id",
                    "owned_by_org_id": "owned_by_org_id",
                    "owned_by_user_id": "owned_by_user_id",
                    "schema_version": 1,
                    "service_line": "on_demand",
                    "shipper_org_id": "shipper_org_id",
                    "task_groups": [
                      {
                        "task_group_key": "task_group_key",
                        "task_group_type": "chrt_ground_provider",
                        "tasks": [
                          {
                            "datetime_windows_dateparser_str": [
                              {
                                "time_zone_name": "America/New_York"
                              }
                            ],
                            "task_key": "task_key"
                          }
                        ]
                      }
                    ],
                    "task_lists_to_apply_at_order_creation": [
                      {
                        "task_list_id": "task_list_id"
                      }
                    ],
                    "task_lists_to_apply_at_order_staging": [
                      {
                        "task_list_id": "task_list_id"
                      }
                    ]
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
        let expectedResponse = OrderTemplateNewExpandedRes(
            allowedActions: [
                OrderTemplateNewExpandedResAllowedActionsItem.shippingActionEnum(
                    ShippingActionEnum.readOrderForShipper
                )
            ],
            orderTemplateNew: OrderTemplateNew1(
                id: "_id",
                archivedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                cargos: Optional([
                    OrderTemplateNewCargo1(
                        cargoKey: "cargo_key",
                        cargoType: CargoTypeEnum1.spareParts
                    )
                ]),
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
                coordinatorShipperAccountId: Optional("coordinator_shipper_account_id"),
                createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                description: Optional("description"),
                enabledSurchargeTypes: Optional([
                    OrderBillingSurchargeTypeEnum1.equipment
                ]),
                lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                lastUsedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                name: "name",
                notificationIntentsAdHoc: Optional([
                    OrderTemplateNewNotificationIntentAdHoc1(
                        contactId: "contact_id"
                    )
                ]),
                offChrtReferenceId: Optional("off_chrt_reference_id"),
                offChrtShipperOrgDataId: Optional("off_chrt_shipper_org_data_id"),
                ownedByOrgId: "owned_by_org_id",
                ownedByUserId: "owned_by_user_id",
                schemaVersion: 1,
                serviceLine: Optional(ServiceLineEnum.onDemand),
                shipperOrgId: Optional("shipper_org_id"),
                taskGroups: Optional([
                    OrderTemplateNewTaskGroup1(
                        taskGroupKey: "task_group_key",
                        taskGroupType: TaskGroupTypeEnum1.chrtGroundProvider,
                        tasks: Optional([
                            OrderTemplateNewTask1(
                                datetimeWindowsDateparserStr: Optional([
                                    OrderTemplateNewDateTimeWindow1(
                                        timeZoneName: "America/New_York"
                                    )
                                ]),
                                taskKey: "task_key"
                            )
                        ])
                    )
                ]),
                taskListsToApplyAtOrderCreation: Optional([
                    TaskListToApplyToOrder1(
                        taskListId: "task_list_id"
                    )
                ]),
                taskListsToApplyAtOrderStaging: Optional([
                    TaskListToApplyToOrder1(
                        taskListId: "task_list_id"
                    )
                ])
            )
        )
        let response = try await client.shipping.orderTemplatesNew.getByIdV1(
            orderTemplateId: "order_template_id",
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
        let response = try await client.shipping.orderTemplatesNew.deleteV1(
            orderTemplateId: "order_template_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}