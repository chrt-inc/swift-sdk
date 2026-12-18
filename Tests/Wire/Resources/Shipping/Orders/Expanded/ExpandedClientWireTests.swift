import Foundation
import Testing
import Chrt

@Suite("ExpandedClient Wire Tests") struct ExpandedClientWireTests {
    @Test func forProviderOperatorsV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "allowed_actions": [
                    "readOrderForShipper"
                  ],
                  "coordinator_departments": [
                    {
                      "_id": "_id",
                      "created_at": "2024-01-15T09:30:00Z",
                      "created_by_user_id": "created_by_user_id",
                      "department_type": "aerospace",
                      "location": {
                        "geometry": {
                          "geometries": [
                            {
                              "coordinates": [
                                []
                              ],
                              "type": "LineString"
                            }
                          ],
                          "type": "GeometryCollection"
                        },
                        "type": "Feature"
                      },
                      "name": "name",
                      "operator_user_ids": [
                        "operator_user_ids"
                      ],
                      "org_id": "org_id",
                      "schema_version": 1,
                      "short_id": "123-456"
                    }
                  ],
                  "coordinator_org_company_name": "coordinator_org_company_name",
                  "coordinator_org_handle": "coordinator_org_handle",
                  "coordinator_shipper_accounts": [
                    {
                      "_id": "_id",
                      "created_by_org_id": "created_by_org_id",
                      "created_by_user_id": "created_by_user_id",
                      "location": {
                        "geometry": {
                          "geometries": [
                            {
                              "coordinates": [
                                []
                              ],
                              "type": "LineString"
                            }
                          ],
                          "type": "GeometryCollection"
                        },
                        "type": "Feature"
                      },
                      "name": "name",
                      "off_chrt_org_data_id": "off_chrt_org_data_id",
                      "org_id": "org_id",
                      "schema_version": 1
                    }
                  ],
                  "coordinator_task_lists_to_apply_at_order_staging_expanded": [
                    {
                      "operations_task_list": {
                        "_id": "_id",
                        "created_at_timestamp": "2024-01-15T09:30:00Z",
                        "created_by_user_id": "created_by_user_id",
                        "name": "name",
                        "org_id": "org_id",
                        "schema_version": 1,
                        "updated_at_timestamp": "2024-01-15T09:30:00Z"
                      },
                      "task_list_to_apply": {
                        "task_list_id": "task_list_id"
                      }
                    }
                  ],
                  "notification_intents_ad_hoc": [
                    {
                      "_id": "_id",
                      "contact_id": "contact_id",
                      "created_at_timestamp": "2024-01-15T09:30:00Z",
                      "created_by_org_id": "created_by_org_id",
                      "created_by_user_id": "created_by_user_id",
                      "email_events": [
                        "shipping.order.staged"
                      ],
                      "order_id": "order_id",
                      "push_events": [
                        "shipping.order.staged"
                      ],
                      "schema_version": 1,
                      "session_id": "session_id",
                      "sms_events": [
                        "shipping.order.staged"
                      ]
                    }
                  ],
                  "off_chrt_shipper_org_company_name": "off_chrt_shipper_org_company_name",
                  "order": {
                    "_id": "_id",
                    "awb_numbers": [
                      "awb_numbers"
                    ],
                    "cancelled_at_timestamp": "2024-01-15T09:30:00Z",
                    "completed_at_timestamp": "2024-01-15T09:30:00Z",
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
                    "coordinator_task_lists_to_apply_at_order_staging": [
                      {
                        "task_list_id": "task_list_id"
                      }
                    ],
                    "created_by_org_id": "created_by_org_id",
                    "created_by_user_id": "created_by_user_id",
                    "creation_idempotency_key": "creation_idempotency_key",
                    "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                    "exception_at_timestamp": "2024-01-15T09:30:00Z",
                    "in_progress_at_timestamp": "2024-01-15T09:30:00Z",
                    "invoice_ids": [
                      "invoice_ids"
                    ],
                    "last_delivery_task_completed_at_timestamp": "2024-01-15T09:30:00Z",
                    "off_chrt_reference_id": "off_chrt_reference_id",
                    "off_chrt_shipper_org_data_id": "off_chrt_shipper_org_data_id",
                    "order_classification_by_task_group_type": "chrt_ground_provider",
                    "order_schedule_id": "order_schedule_id",
                    "order_schedule_run_idempotency_key": "order_schedule_run_idempotency_key",
                    "order_template_new_id": "order_template_new_id",
                    "schema_version": 1,
                    "service_line": "on_demand",
                    "shipper_org_id": "shipper_org_id",
                    "short_id": "1234-5678",
                    "staged_at_timestamp": "2024-01-15T09:30:00Z",
                    "status": "draft",
                    "task_group_details": [
                      {
                        "status": "draft",
                        "task_group_id": "task_group_id",
                        "task_group_type": "chrt_ground_provider"
                      }
                    ]
                  },
                  "provider_roles": [
                    "coordinator"
                  ],
                  "shipper_org_company_name": "shipper_org_company_name",
                  "task_groups_expanded": [
                    {
                      "allowed_actions": [
                        "readOrderForShipper"
                      ],
                      "awb_numbers": [
                        "awb_numbers"
                      ],
                      "coordinator_org_company_name": "coordinator_org_company_name",
                      "coordinator_org_handle": "coordinator_org_handle",
                      "coordinator_org_id": "coordinator_org_id",
                      "driver": {
                        "_id": "_id",
                        "org_id": "org_id",
                        "schema_version": 1,
                        "user_id": "user_id"
                      },
                      "executor_departments": [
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
                      "executor_org_company_name": "executor_org_company_name",
                      "executor_org_handle": "executor_org_handle",
                      "executor_org_id": "executor_org_id",
                      "off_chrt_executor_org_company_name": "off_chrt_executor_org_company_name",
                      "off_chrt_executor_org_data_id": "off_chrt_executor_org_data_id",
                      "off_chrt_shipper_org_company_name": "off_chrt_shipper_org_company_name",
                      "off_chrt_shipper_org_data_id": "off_chrt_shipper_org_data_id",
                      "shipper_org_company_name": "shipper_org_company_name",
                      "shipper_org_id": "shipper_org_id",
                      "task_group": {
                        "_id": "_id",
                        "created_by_org_id": "created_by_org_id",
                        "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                        "order_id": "order_id",
                        "order_short_id": "1234-5678",
                        "schema_version": 1,
                        "short_id": "123-456-789",
                        "task_group_type": "chrt_ground_provider"
                      },
                      "tasks_expanded": [
                        {
                          "cargos": [
                            {
                              "cargo": {
                                "_id": "_id",
                                "cargo_type": "spare_parts",
                                "created_by_org_id": "created_by_org_id",
                                "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                                "order_id": "order_id",
                                "order_short_id": "1234-5678",
                                "schema_version": 1
                              }
                            }
                          ],
                          "task": {
                            "_id": "_id",
                            "created_by_org_id": "created_by_org_id",
                            "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                            "order_id": "order_id",
                            "order_short_id": "1234-5678",
                            "schema_version": 1,
                            "short_id": "12345-67890",
                            "task_group_id": "task_group_id"
                          },
                          "task_artifacts": [
                            {
                              "_id": "_id",
                              "created_by_org_id": "created_by_org_id",
                              "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                              "order_id": "order_id",
                              "order_short_id": "1234-5678",
                              "schema_version": 1,
                              "task_group_id": "task_group_id",
                              "task_id": "task_id",
                              "type": "image"
                            }
                          ]
                        }
                      ]
                    }
                  ],
                  "unassigned_cargos": [
                    {
                      "allowed_actions": [
                        "readOrderForShipper"
                      ],
                      "cargo": {
                        "_id": "_id",
                        "cargo_type": "spare_parts",
                        "created_by_org_id": "created_by_org_id",
                        "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                        "order_id": "order_id",
                        "order_short_id": "1234-5678",
                        "schema_version": 1
                      }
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
        let expectedResponse = OrderExpandedForProvider(
            allowedActions: Optional([
                OrderExpandedForProviderAllowedActionsItem.shippingActionEnum(
                    ShippingActionEnum.readOrderForShipper
                )
            ]),
            coordinatorDepartments: Optional([
                Department1(
                    id: "_id",
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    createdByUserId: "created_by_user_id",
                    departmentType: DepartmentTypeEnum.aerospace,
                    location: Optional(LocationFeature(
                        geometry: Geometry.geometryCollection(
                            .init(
                                geometries: [
                                    GeometriesItem.lineString(
                                        .init(
                                            coordinates: [
                                                CoordinatesItem.position2D(
                                                    []
                                                )
                                            ],
                                            additionalProperties: [
                                                "type": JSONValue.string("LineString")
                                            ]
                                        )
                                    )
                                ],
                                additionalProperties: [
                                    "type": JSONValue.string("GeometryCollection")
                                ]
                            )
                        ),
                        type: .feature
                    )),
                    name: "name",
                    operatorUserIds: Optional([
                        "operator_user_ids"
                    ]),
                    orgId: "org_id",
                    schemaVersion: 1,
                    shortId: "123-456"
                )
            ]),
            coordinatorOrgCompanyName: Optional("coordinator_org_company_name"),
            coordinatorOrgHandle: Optional("coordinator_org_handle"),
            coordinatorShipperAccounts: Optional([
                Account1(
                    id: "_id",
                    createdByOrgId: "created_by_org_id",
                    createdByUserId: "created_by_user_id",
                    location: Optional(LocationFeature(
                        geometry: Geometry.geometryCollection(
                            .init(
                                geometries: [
                                    GeometriesItem.lineString(
                                        .init(
                                            coordinates: [
                                                CoordinatesItem.position2D(
                                                    []
                                                )
                                            ],
                                            additionalProperties: [
                                                "type": JSONValue.string("LineString")
                                            ]
                                        )
                                    )
                                ],
                                additionalProperties: [
                                    "type": JSONValue.string("GeometryCollection")
                                ]
                            )
                        ),
                        type: .feature
                    )),
                    name: "name",
                    offChrtOrgDataId: Optional("off_chrt_org_data_id"),
                    orgId: Optional("org_id"),
                    schemaVersion: 1
                )
            ]),
            coordinatorTaskListsToApplyAtOrderStagingExpanded: Optional([
                TaskListToApplyToOrderExpanded(
                    operationsTaskList: Optional(OperationsTaskList1(
                        id: "_id",
                        createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        createdByUserId: "created_by_user_id",
                        name: "name",
                        orgId: "org_id",
                        schemaVersion: 1,
                        updatedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                    )),
                    taskListToApply: TaskListToApplyToOrder1(
                        taskListId: "task_list_id"
                    )
                )
            ]),
            notificationIntentsAdHoc: Optional([
                NotificationIntentAdHoc1(
                    id: "_id",
                    contactId: "contact_id",
                    createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    createdByOrgId: "created_by_org_id",
                    createdByUserId: "created_by_user_id",
                    emailEvents: Optional([
                        NotificationEventsForAdHocEnum.shippingOrderStaged
                    ]),
                    orderId: Optional("order_id"),
                    pushEvents: Optional([
                        NotificationEventsForAdHocEnum.shippingOrderStaged
                    ]),
                    schemaVersion: 1,
                    sessionId: Optional("session_id"),
                    smsEvents: Optional([
                        NotificationEventsForAdHocEnum.shippingOrderStaged
                    ])
                )
            ]),
            offChrtShipperOrgCompanyName: Optional("off_chrt_shipper_org_company_name"),
            order: OrderLimitedForProvider1(
                id: "_id",
                awbNumbers: Optional([
                    "awb_numbers"
                ]),
                cancelledAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                completedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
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
                coordinatorTaskListsToApplyAtOrderStaging: Optional([
                    TaskListToApplyToOrder1(
                        taskListId: "task_list_id"
                    )
                ]),
                createdByOrgId: "created_by_org_id",
                createdByUserId: Optional("created_by_user_id"),
                creationIdempotencyKey: Optional("creation_idempotency_key"),
                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                exceptionAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                inProgressAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                invoiceIds: Optional([
                    "invoice_ids"
                ]),
                lastDeliveryTaskCompletedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                offChrtReferenceId: Optional("off_chrt_reference_id"),
                offChrtShipperOrgDataId: Optional("off_chrt_shipper_org_data_id"),
                orderClassificationByTaskGroupType: Optional(TaskGroupTypeEnum1.chrtGroundProvider),
                orderScheduleId: Optional("order_schedule_id"),
                orderScheduleRunIdempotencyKey: Optional("order_schedule_run_idempotency_key"),
                orderTemplateNewId: Optional("order_template_new_id"),
                schemaVersion: 1,
                serviceLine: Optional(ServiceLineEnum.onDemand),
                shipperOrgId: Optional("shipper_org_id"),
                shortId: "1234-5678",
                stagedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                status: Optional(OrderStatusEnum1.draft),
                taskGroupDetails: Optional([
                    OrderTaskGroupExecutorDetails1(
                        status: TaskGroupStatusEnum1.draft,
                        taskGroupId: "task_group_id",
                        taskGroupType: TaskGroupTypeEnum1.chrtGroundProvider
                    )
                ])
            ),
            providerRoles: [
                OrderProviderRoleEnum.coordinator
            ],
            shipperOrgCompanyName: Optional("shipper_org_company_name"),
            taskGroupsExpanded: Optional([
                TaskGroupExpanded(
                    allowedActions: Optional([
                        TaskGroupExpandedAllowedActionsItem.shippingActionEnum(
                            ShippingActionEnum.readOrderForShipper
                        )
                    ]),
                    awbNumbers: Optional([
                        "awb_numbers"
                    ]),
                    coordinatorOrgCompanyName: Optional("coordinator_org_company_name"),
                    coordinatorOrgHandle: Optional("coordinator_org_handle"),
                    coordinatorOrgId: Optional("coordinator_org_id"),
                    driver: Optional(Driver.driver1(
                        Driver1(
                            id: "_id",
                            orgId: "org_id",
                            schemaVersion: 1,
                            userId: "user_id"
                        )
                    )),
                    executorDepartments: Optional([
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
                    executorOrgCompanyName: Optional("executor_org_company_name"),
                    executorOrgHandle: Optional("executor_org_handle"),
                    executorOrgId: Optional("executor_org_id"),
                    offChrtExecutorOrgCompanyName: Optional("off_chrt_executor_org_company_name"),
                    offChrtExecutorOrgDataId: Optional("off_chrt_executor_org_data_id"),
                    offChrtShipperOrgCompanyName: Optional("off_chrt_shipper_org_company_name"),
                    offChrtShipperOrgDataId: Optional("off_chrt_shipper_org_data_id"),
                    shipperOrgCompanyName: Optional("shipper_org_company_name"),
                    shipperOrgId: Optional("shipper_org_id"),
                    taskGroup: TaskGroup1(
                        id: "_id",
                        createdByOrgId: "created_by_org_id",
                        draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        orderId: "order_id",
                        orderShortId: "1234-5678",
                        schemaVersion: 1,
                        shortId: "123-456-789",
                        taskGroupType: TaskGroupTypeEnum1.chrtGroundProvider
                    ),
                    tasksExpanded: Optional([
                        TaskExpanded(
                            cargos: Optional([
                                CargoExpanded(
                                    cargo: Cargo1(
                                        id: "_id",
                                        cargoType: CargoTypeEnum1.spareParts,
                                        createdByOrgId: "created_by_org_id",
                                        draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                        orderId: "order_id",
                                        orderShortId: "1234-5678",
                                        schemaVersion: 1
                                    )
                                )
                            ]),
                            task: Task1(
                                id: "_id",
                                createdByOrgId: "created_by_org_id",
                                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                orderId: "order_id",
                                orderShortId: "1234-5678",
                                schemaVersion: 1,
                                shortId: "12345-67890",
                                taskGroupId: "task_group_id"
                            ),
                            taskArtifacts: Optional([
                                TaskArtifact1(
                                    id: "_id",
                                    createdByOrgId: "created_by_org_id",
                                    draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                    orderId: "order_id",
                                    orderShortId: "1234-5678",
                                    schemaVersion: 1,
                                    taskGroupId: "task_group_id",
                                    taskId: "task_id",
                                    type: TaskArtifactTypeEnum1.image
                                )
                            ])
                        )
                    ])
                )
            ]),
            unassignedCargos: Optional([
                CargoExpanded(
                    allowedActions: Optional([
                        CargoExpandedAllowedActionsItem.shippingActionEnum(
                            ShippingActionEnum.readOrderForShipper
                        )
                    ]),
                    cargo: Cargo1(
                        id: "_id",
                        cargoType: CargoTypeEnum1.spareParts,
                        createdByOrgId: "created_by_org_id",
                        draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        orderId: "order_id",
                        orderShortId: "1234-5678",
                        schemaVersion: 1
                    )
                )
            ])
        )
        let response = try await client.shipping.orders.expanded.forProviderOperatorsV1(
            orderRef: "order_ref",
            request: OrderAndTaskGroupExpandedReq(

            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func forShipperOperatorsV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "allowed_actions": [
                    "readOrderForShipper"
                  ],
                  "coordinator_org_company_name": "coordinator_org_company_name",
                  "coordinator_org_handle": "coordinator_org_handle",
                  "coordinator_shipper_accounts": [
                    {
                      "_id": "_id",
                      "created_by_org_id": "created_by_org_id",
                      "created_by_user_id": "created_by_user_id",
                      "location": {
                        "geometry": {
                          "geometries": [
                            {
                              "coordinates": [
                                []
                              ],
                              "type": "LineString"
                            }
                          ],
                          "type": "GeometryCollection"
                        },
                        "type": "Feature"
                      },
                      "name": "name",
                      "off_chrt_org_data_id": "off_chrt_org_data_id",
                      "org_id": "org_id",
                      "schema_version": 1
                    }
                  ],
                  "notification_intents_ad_hoc": [
                    {
                      "_id": "_id",
                      "contact_id": "contact_id",
                      "created_at_timestamp": "2024-01-15T09:30:00Z",
                      "created_by_org_id": "created_by_org_id",
                      "created_by_user_id": "created_by_user_id",
                      "email_events": [
                        "shipping.order.staged"
                      ],
                      "order_id": "order_id",
                      "push_events": [
                        "shipping.order.staged"
                      ],
                      "schema_version": 1,
                      "session_id": "session_id",
                      "sms_events": [
                        "shipping.order.staged"
                      ]
                    }
                  ],
                  "off_chrt_shipper_org_company_name": "off_chrt_shipper_org_company_name",
                  "order": {
                    "_id": "_id",
                    "awb_numbers": [
                      "awb_numbers"
                    ],
                    "cancelled_at_timestamp": "2024-01-15T09:30:00Z",
                    "completed_at_timestamp": "2024-01-15T09:30:00Z",
                    "coordinator_org_id": "coordinator_org_id",
                    "created_by_org_id": "created_by_org_id",
                    "created_by_user_id": "created_by_user_id",
                    "creation_idempotency_key": "creation_idempotency_key",
                    "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                    "exception_at_timestamp": "2024-01-15T09:30:00Z",
                    "in_progress_at_timestamp": "2024-01-15T09:30:00Z",
                    "invoice_ids": [
                      "invoice_ids"
                    ],
                    "last_delivery_task_completed_at_timestamp": "2024-01-15T09:30:00Z",
                    "off_chrt_reference_id": "off_chrt_reference_id",
                    "off_chrt_shipper_org_data_id": "off_chrt_shipper_org_data_id",
                    "order_classification_by_task_group_type": "chrt_ground_provider",
                    "order_schedule_id": "order_schedule_id",
                    "order_schedule_run_idempotency_key": "order_schedule_run_idempotency_key",
                    "order_template_new_id": "order_template_new_id",
                    "schema_version": 1,
                    "service_line": "on_demand",
                    "shipper_org_id": "shipper_org_id",
                    "short_id": "1234-5678",
                    "staged_at_timestamp": "2024-01-15T09:30:00Z",
                    "status": "draft",
                    "task_group_details": [
                      {
                        "status": "draft",
                        "task_group_id": "task_group_id",
                        "task_group_type": "chrt_ground_provider"
                      }
                    ]
                  },
                  "shipper_org_company_name": "shipper_org_company_name",
                  "task_groups_expanded": [
                    {
                      "allowed_actions": [
                        "readOrderForShipper"
                      ],
                      "awb_numbers": [
                        "awb_numbers"
                      ],
                      "coordinator_org_company_name": "coordinator_org_company_name",
                      "coordinator_org_handle": "coordinator_org_handle",
                      "coordinator_org_id": "coordinator_org_id",
                      "driver": {
                        "_id": "_id",
                        "org_id": "org_id",
                        "schema_version": 1,
                        "user_id": "user_id"
                      },
                      "executor_departments": [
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
                      "executor_org_company_name": "executor_org_company_name",
                      "executor_org_handle": "executor_org_handle",
                      "executor_org_id": "executor_org_id",
                      "off_chrt_executor_org_company_name": "off_chrt_executor_org_company_name",
                      "off_chrt_executor_org_data_id": "off_chrt_executor_org_data_id",
                      "off_chrt_shipper_org_company_name": "off_chrt_shipper_org_company_name",
                      "off_chrt_shipper_org_data_id": "off_chrt_shipper_org_data_id",
                      "shipper_org_company_name": "shipper_org_company_name",
                      "shipper_org_id": "shipper_org_id",
                      "task_group": {
                        "_id": "_id",
                        "created_by_org_id": "created_by_org_id",
                        "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                        "order_id": "order_id",
                        "order_short_id": "1234-5678",
                        "schema_version": 1,
                        "short_id": "123-456-789",
                        "task_group_type": "chrt_ground_provider"
                      },
                      "tasks_expanded": [
                        {
                          "cargos": [
                            {
                              "cargo": {
                                "_id": "_id",
                                "cargo_type": "spare_parts",
                                "created_by_org_id": "created_by_org_id",
                                "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                                "order_id": "order_id",
                                "order_short_id": "1234-5678",
                                "schema_version": 1
                              }
                            }
                          ],
                          "task": {
                            "_id": "_id",
                            "created_by_org_id": "created_by_org_id",
                            "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                            "order_id": "order_id",
                            "order_short_id": "1234-5678",
                            "schema_version": 1,
                            "short_id": "12345-67890",
                            "task_group_id": "task_group_id"
                          },
                          "task_artifacts": [
                            {
                              "_id": "_id",
                              "created_by_org_id": "created_by_org_id",
                              "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                              "order_id": "order_id",
                              "order_short_id": "1234-5678",
                              "schema_version": 1,
                              "task_group_id": "task_group_id",
                              "task_id": "task_id",
                              "type": "image"
                            }
                          ]
                        }
                      ]
                    }
                  ],
                  "unassigned_cargos": [
                    {
                      "allowed_actions": [
                        "readOrderForShipper"
                      ],
                      "cargo": {
                        "_id": "_id",
                        "cargo_type": "spare_parts",
                        "created_by_org_id": "created_by_org_id",
                        "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                        "order_id": "order_id",
                        "order_short_id": "1234-5678",
                        "schema_version": 1
                      }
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
        let expectedResponse = OrderExpandedForShipper(
            allowedActions: Optional([
                OrderExpandedForShipperAllowedActionsItem.shippingActionEnum(
                    ShippingActionEnum.readOrderForShipper
                )
            ]),
            coordinatorOrgCompanyName: Optional("coordinator_org_company_name"),
            coordinatorOrgHandle: Optional("coordinator_org_handle"),
            coordinatorShipperAccounts: Optional([
                Account1(
                    id: "_id",
                    createdByOrgId: "created_by_org_id",
                    createdByUserId: "created_by_user_id",
                    location: Optional(LocationFeature(
                        geometry: Geometry.geometryCollection(
                            .init(
                                geometries: [
                                    GeometriesItem.lineString(
                                        .init(
                                            coordinates: [
                                                CoordinatesItem.position2D(
                                                    []
                                                )
                                            ],
                                            additionalProperties: [
                                                "type": JSONValue.string("LineString")
                                            ]
                                        )
                                    )
                                ],
                                additionalProperties: [
                                    "type": JSONValue.string("GeometryCollection")
                                ]
                            )
                        ),
                        type: .feature
                    )),
                    name: "name",
                    offChrtOrgDataId: Optional("off_chrt_org_data_id"),
                    orgId: Optional("org_id"),
                    schemaVersion: 1
                )
            ]),
            notificationIntentsAdHoc: Optional([
                NotificationIntentAdHoc1(
                    id: "_id",
                    contactId: "contact_id",
                    createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    createdByOrgId: "created_by_org_id",
                    createdByUserId: "created_by_user_id",
                    emailEvents: Optional([
                        NotificationEventsForAdHocEnum.shippingOrderStaged
                    ]),
                    orderId: Optional("order_id"),
                    pushEvents: Optional([
                        NotificationEventsForAdHocEnum.shippingOrderStaged
                    ]),
                    schemaVersion: 1,
                    sessionId: Optional("session_id"),
                    smsEvents: Optional([
                        NotificationEventsForAdHocEnum.shippingOrderStaged
                    ])
                )
            ]),
            offChrtShipperOrgCompanyName: Optional("off_chrt_shipper_org_company_name"),
            order: OrderLimitedForShipper1(
                id: "_id",
                awbNumbers: Optional([
                    "awb_numbers"
                ]),
                cancelledAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                completedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                coordinatorOrgId: Optional("coordinator_org_id"),
                createdByOrgId: "created_by_org_id",
                createdByUserId: "created_by_user_id",
                creationIdempotencyKey: Optional("creation_idempotency_key"),
                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                exceptionAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                inProgressAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                invoiceIds: Optional([
                    "invoice_ids"
                ]),
                lastDeliveryTaskCompletedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                offChrtReferenceId: Optional("off_chrt_reference_id"),
                offChrtShipperOrgDataId: Optional("off_chrt_shipper_org_data_id"),
                orderClassificationByTaskGroupType: Optional(TaskGroupTypeEnum1.chrtGroundProvider),
                orderScheduleId: Optional("order_schedule_id"),
                orderScheduleRunIdempotencyKey: Optional("order_schedule_run_idempotency_key"),
                orderTemplateNewId: Optional("order_template_new_id"),
                schemaVersion: 1,
                serviceLine: Optional(ServiceLineEnum.onDemand),
                shipperOrgId: Optional("shipper_org_id"),
                shortId: "1234-5678",
                stagedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                status: Optional(OrderStatusEnum1.draft),
                taskGroupDetails: Optional([
                    OrderTaskGroupSharedDetails1(
                        status: TaskGroupStatusEnum1.draft,
                        taskGroupId: "task_group_id",
                        taskGroupType: TaskGroupTypeEnum1.chrtGroundProvider
                    )
                ])
            ),
            shipperOrgCompanyName: Optional("shipper_org_company_name"),
            taskGroupsExpanded: Optional([
                TaskGroupExpanded(
                    allowedActions: Optional([
                        TaskGroupExpandedAllowedActionsItem.shippingActionEnum(
                            ShippingActionEnum.readOrderForShipper
                        )
                    ]),
                    awbNumbers: Optional([
                        "awb_numbers"
                    ]),
                    coordinatorOrgCompanyName: Optional("coordinator_org_company_name"),
                    coordinatorOrgHandle: Optional("coordinator_org_handle"),
                    coordinatorOrgId: Optional("coordinator_org_id"),
                    driver: Optional(Driver.driver1(
                        Driver1(
                            id: "_id",
                            orgId: "org_id",
                            schemaVersion: 1,
                            userId: "user_id"
                        )
                    )),
                    executorDepartments: Optional([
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
                    executorOrgCompanyName: Optional("executor_org_company_name"),
                    executorOrgHandle: Optional("executor_org_handle"),
                    executorOrgId: Optional("executor_org_id"),
                    offChrtExecutorOrgCompanyName: Optional("off_chrt_executor_org_company_name"),
                    offChrtExecutorOrgDataId: Optional("off_chrt_executor_org_data_id"),
                    offChrtShipperOrgCompanyName: Optional("off_chrt_shipper_org_company_name"),
                    offChrtShipperOrgDataId: Optional("off_chrt_shipper_org_data_id"),
                    shipperOrgCompanyName: Optional("shipper_org_company_name"),
                    shipperOrgId: Optional("shipper_org_id"),
                    taskGroup: TaskGroup1(
                        id: "_id",
                        createdByOrgId: "created_by_org_id",
                        draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        orderId: "order_id",
                        orderShortId: "1234-5678",
                        schemaVersion: 1,
                        shortId: "123-456-789",
                        taskGroupType: TaskGroupTypeEnum1.chrtGroundProvider
                    ),
                    tasksExpanded: Optional([
                        TaskExpanded(
                            cargos: Optional([
                                CargoExpanded(
                                    cargo: Cargo1(
                                        id: "_id",
                                        cargoType: CargoTypeEnum1.spareParts,
                                        createdByOrgId: "created_by_org_id",
                                        draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                        orderId: "order_id",
                                        orderShortId: "1234-5678",
                                        schemaVersion: 1
                                    )
                                )
                            ]),
                            task: Task1(
                                id: "_id",
                                createdByOrgId: "created_by_org_id",
                                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                orderId: "order_id",
                                orderShortId: "1234-5678",
                                schemaVersion: 1,
                                shortId: "12345-67890",
                                taskGroupId: "task_group_id"
                            ),
                            taskArtifacts: Optional([
                                TaskArtifact1(
                                    id: "_id",
                                    createdByOrgId: "created_by_org_id",
                                    draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                    orderId: "order_id",
                                    orderShortId: "1234-5678",
                                    schemaVersion: 1,
                                    taskGroupId: "task_group_id",
                                    taskId: "task_id",
                                    type: TaskArtifactTypeEnum1.image
                                )
                            ])
                        )
                    ])
                )
            ]),
            unassignedCargos: Optional([
                CargoExpanded(
                    allowedActions: Optional([
                        CargoExpandedAllowedActionsItem.shippingActionEnum(
                            ShippingActionEnum.readOrderForShipper
                        )
                    ]),
                    cargo: Cargo1(
                        id: "_id",
                        cargoType: CargoTypeEnum1.spareParts,
                        createdByOrgId: "created_by_org_id",
                        draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        orderId: "order_id",
                        orderShortId: "1234-5678",
                        schemaVersion: 1
                    )
                )
            ])
        )
        let response = try await client.shipping.orders.expanded.forShipperOperatorsV1(
            orderRef: "order_ref",
            request: OrderAndTaskGroupExpandedReq(

            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listByTaskForProviderOperatorsV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "applied_time_bounds": {
                    "order": {
                      "cancelled_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "cancelled_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "cancelled_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "completed_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "completed_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "completed_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "draft_started_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "draft_started_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "draft_started_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "exception_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "exception_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "exception_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "in_progress_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "in_progress_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "in_progress_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "last_delivery_task_completed_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "last_delivery_task_completed_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "last_delivery_task_completed_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "staged_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "staged_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "staged_at_timestamp_lte": "2024-01-15T09:30:00Z"
                    },
                    "planned_window": {
                      "end": "2024-01-15T09:30:00Z",
                      "mode": "overlaps",
                      "start": "2024-01-15T09:30:00Z"
                    },
                    "recorded_event": {
                      "end": "2024-01-15T09:30:00Z",
                      "event": "draft_started",
                      "start": "2024-01-15T09:30:00Z"
                    }
                  },
                  "items": [
                    {
                      "allowed_actions": [
                        "readOrderForShipper"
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
                      "coordinator_org_company_name": "coordinator_org_company_name",
                      "coordinator_org_handle": "coordinator_org_handle",
                      "coordinator_shipper_accounts": [
                        {
                          "_id": "_id",
                          "created_by_org_id": "created_by_org_id",
                          "created_by_user_id": "created_by_user_id",
                          "name": "name",
                          "schema_version": 1
                        }
                      ],
                      "coordinator_task_lists_to_apply_at_order_staging_expanded": [
                        {
                          "task_list_to_apply": {
                            "task_list_id": "task_list_id"
                          }
                        }
                      ],
                      "notification_intents_ad_hoc": [
                        {
                          "_id": "_id",
                          "contact_id": "contact_id",
                          "created_at_timestamp": "2024-01-15T09:30:00Z",
                          "created_by_org_id": "created_by_org_id",
                          "created_by_user_id": "created_by_user_id",
                          "schema_version": 1
                        }
                      ],
                      "off_chrt_shipper_org_company_name": "off_chrt_shipper_org_company_name",
                      "order": {
                        "_id": "_id",
                        "created_by_org_id": "created_by_org_id",
                        "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                        "schema_version": 1,
                        "short_id": "1234-5678"
                      },
                      "provider_roles": [
                        "coordinator"
                      ],
                      "shipper_org_company_name": "shipper_org_company_name",
                      "task_groups_expanded": [
                        {
                          "executor_departments": [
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
                          "task_group": {
                            "_id": "_id",
                            "created_by_org_id": "created_by_org_id",
                            "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                            "order_id": "order_id",
                            "order_short_id": "1234-5678",
                            "schema_version": 1,
                            "short_id": "123-456-789",
                            "task_group_type": "chrt_ground_provider"
                          },
                          "tasks_expanded": [
                            {
                              "cargos": [
                                {
                                  "cargo": {
                                    "_id": "_id",
                                    "cargo_type": "spare_parts",
                                    "created_by_org_id": "created_by_org_id",
                                    "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                                    "order_id": "order_id",
                                    "order_short_id": "1234-5678",
                                    "schema_version": 1
                                  }
                                }
                              ],
                              "task": {
                                "_id": "_id",
                                "created_by_org_id": "created_by_org_id",
                                "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                                "order_id": "order_id",
                                "order_short_id": "1234-5678",
                                "schema_version": 1,
                                "short_id": "12345-67890",
                                "task_group_id": "task_group_id"
                              },
                              "task_artifacts": [
                                {
                                  "_id": "_id",
                                  "created_by_org_id": "created_by_org_id",
                                  "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                                  "order_id": "order_id",
                                  "order_short_id": "1234-5678",
                                  "schema_version": 1,
                                  "task_group_id": "task_group_id",
                                  "task_id": "task_id",
                                  "type": "image"
                                }
                              ]
                            }
                          ]
                        }
                      ],
                      "unassigned_cargos": [
                        {
                          "cargo": {
                            "_id": "_id",
                            "cargo_type": "spare_parts",
                            "created_by_org_id": "created_by_org_id",
                            "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                            "order_id": "order_id",
                            "order_short_id": "1234-5678",
                            "schema_version": 1
                          }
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
        let expectedResponse = OrdersForProvidersExecutionRes(
            appliedTimeBounds: OrdersForProvidersExecutionTimes(
                order: Optional(OrdersForProvidersOrderTimes(
                    cancelledAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    cancelledAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    cancelledAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    completedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    completedAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    completedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    draftStartedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    draftStartedAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    draftStartedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    exceptionAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    exceptionAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    exceptionAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    inProgressAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    inProgressAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    inProgressAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastDeliveryTaskCompletedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastDeliveryTaskCompletedAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastDeliveryTaskCompletedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    stagedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    stagedAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    stagedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601))
                )),
                plannedWindow: Optional(OrdersForProvidersPlannedWindowTimes(
                    end: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    mode: OrdersForProvidersPlannedWindowMode.overlaps,
                    start: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                recordedEvent: Optional(OrdersForProvidersTaskEventTimes(
                    end: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    event: OrdersForProvidersTaskEvent.draftStarted,
                    start: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ))
            ),
            items: [
                OrderExpandedForProvider(
                    allowedActions: Optional([
                        OrderExpandedForProviderAllowedActionsItem.shippingActionEnum(
                            ShippingActionEnum.readOrderForShipper
                        )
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
                    coordinatorOrgCompanyName: Optional("coordinator_org_company_name"),
                    coordinatorOrgHandle: Optional("coordinator_org_handle"),
                    coordinatorShipperAccounts: Optional([
                        Account1(
                            id: "_id",
                            createdByOrgId: "created_by_org_id",
                            createdByUserId: "created_by_user_id",
                            name: "name",
                            schemaVersion: 1
                        )
                    ]),
                    coordinatorTaskListsToApplyAtOrderStagingExpanded: Optional([
                        TaskListToApplyToOrderExpanded(
                            taskListToApply: TaskListToApplyToOrder1(
                                taskListId: "task_list_id"
                            )
                        )
                    ]),
                    notificationIntentsAdHoc: Optional([
                        NotificationIntentAdHoc1(
                            id: "_id",
                            contactId: "contact_id",
                            createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                            createdByOrgId: "created_by_org_id",
                            createdByUserId: "created_by_user_id",
                            schemaVersion: 1
                        )
                    ]),
                    offChrtShipperOrgCompanyName: Optional("off_chrt_shipper_org_company_name"),
                    order: OrderLimitedForProvider1(
                        id: "_id",
                        createdByOrgId: "created_by_org_id",
                        draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        schemaVersion: 1,
                        shortId: "1234-5678"
                    ),
                    providerRoles: [
                        OrderProviderRoleEnum.coordinator
                    ],
                    shipperOrgCompanyName: Optional("shipper_org_company_name"),
                    taskGroupsExpanded: Optional([
                        TaskGroupExpanded(
                            executorDepartments: Optional([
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
                            taskGroup: TaskGroup1(
                                id: "_id",
                                createdByOrgId: "created_by_org_id",
                                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                orderId: "order_id",
                                orderShortId: "1234-5678",
                                schemaVersion: 1,
                                shortId: "123-456-789",
                                taskGroupType: TaskGroupTypeEnum1.chrtGroundProvider
                            ),
                            tasksExpanded: Optional([
                                TaskExpanded(
                                    cargos: Optional([
                                        CargoExpanded(
                                            cargo: Cargo1(
                                                id: "_id",
                                                cargoType: CargoTypeEnum1.spareParts,
                                                createdByOrgId: "created_by_org_id",
                                                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                                orderId: "order_id",
                                                orderShortId: "1234-5678",
                                                schemaVersion: 1
                                            )
                                        )
                                    ]),
                                    task: Task1(
                                        id: "_id",
                                        createdByOrgId: "created_by_org_id",
                                        draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                        orderId: "order_id",
                                        orderShortId: "1234-5678",
                                        schemaVersion: 1,
                                        shortId: "12345-67890",
                                        taskGroupId: "task_group_id"
                                    ),
                                    taskArtifacts: Optional([
                                        TaskArtifact1(
                                            id: "_id",
                                            createdByOrgId: "created_by_org_id",
                                            draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                            orderId: "order_id",
                                            orderShortId: "1234-5678",
                                            schemaVersion: 1,
                                            taskGroupId: "task_group_id",
                                            taskId: "task_id",
                                            type: TaskArtifactTypeEnum1.image
                                        )
                                    ])
                                )
                            ])
                        )
                    ]),
                    unassignedCargos: Optional([
                        CargoExpanded(
                            cargo: Cargo1(
                                id: "_id",
                                cargoType: CargoTypeEnum1.spareParts,
                                createdByOrgId: "created_by_org_id",
                                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                orderId: "order_id",
                                orderShortId: "1234-5678",
                                schemaVersion: 1
                            )
                        )
                    ])
                )
            ],
            totalCount: 1
        )
        let response = try await client.shipping.orders.expanded.listByTaskForProviderOperatorsV1(
            request: .init(
                expand: OrderAndTaskGroupExpandedReq(

                ),
                page: OrdersForProvidersPage(

                ),
                taskFilter: OrdersForProvidersTaskFilter(

                )
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listForProviderOperatorsV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "items": [
                    {
                      "allowed_actions": [
                        "readOrderForShipper"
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
                      "coordinator_org_company_name": "coordinator_org_company_name",
                      "coordinator_org_handle": "coordinator_org_handle",
                      "coordinator_shipper_accounts": [
                        {
                          "_id": "_id",
                          "created_by_org_id": "created_by_org_id",
                          "created_by_user_id": "created_by_user_id",
                          "name": "name",
                          "schema_version": 1
                        }
                      ],
                      "coordinator_task_lists_to_apply_at_order_staging_expanded": [
                        {
                          "task_list_to_apply": {
                            "task_list_id": "task_list_id"
                          }
                        }
                      ],
                      "notification_intents_ad_hoc": [
                        {
                          "_id": "_id",
                          "contact_id": "contact_id",
                          "created_at_timestamp": "2024-01-15T09:30:00Z",
                          "created_by_org_id": "created_by_org_id",
                          "created_by_user_id": "created_by_user_id",
                          "schema_version": 1
                        }
                      ],
                      "off_chrt_shipper_org_company_name": "off_chrt_shipper_org_company_name",
                      "order": {
                        "_id": "_id",
                        "created_by_org_id": "created_by_org_id",
                        "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                        "schema_version": 1,
                        "short_id": "1234-5678"
                      },
                      "provider_roles": [
                        "coordinator"
                      ],
                      "shipper_org_company_name": "shipper_org_company_name",
                      "task_groups_expanded": [
                        {
                          "executor_departments": [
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
                          "task_group": {
                            "_id": "_id",
                            "created_by_org_id": "created_by_org_id",
                            "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                            "order_id": "order_id",
                            "order_short_id": "1234-5678",
                            "schema_version": 1,
                            "short_id": "123-456-789",
                            "task_group_type": "chrt_ground_provider"
                          },
                          "tasks_expanded": [
                            {
                              "cargos": [
                                {
                                  "cargo": {
                                    "_id": "_id",
                                    "cargo_type": "spare_parts",
                                    "created_by_org_id": "created_by_org_id",
                                    "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                                    "order_id": "order_id",
                                    "order_short_id": "1234-5678",
                                    "schema_version": 1
                                  }
                                }
                              ],
                              "task": {
                                "_id": "_id",
                                "created_by_org_id": "created_by_org_id",
                                "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                                "order_id": "order_id",
                                "order_short_id": "1234-5678",
                                "schema_version": 1,
                                "short_id": "12345-67890",
                                "task_group_id": "task_group_id"
                              },
                              "task_artifacts": [
                                {
                                  "_id": "_id",
                                  "created_by_org_id": "created_by_org_id",
                                  "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                                  "order_id": "order_id",
                                  "order_short_id": "1234-5678",
                                  "schema_version": 1,
                                  "task_group_id": "task_group_id",
                                  "task_id": "task_id",
                                  "type": "image"
                                }
                              ]
                            }
                          ]
                        }
                      ],
                      "unassigned_cargos": [
                        {
                          "cargo": {
                            "_id": "_id",
                            "cargo_type": "spare_parts",
                            "created_by_org_id": "created_by_org_id",
                            "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                            "order_id": "order_id",
                            "order_short_id": "1234-5678",
                            "schema_version": 1
                          }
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
        let expectedResponse = OrdersExpandedListForProviderRes(
            items: [
                OrderExpandedForProvider(
                    allowedActions: Optional([
                        OrderExpandedForProviderAllowedActionsItem.shippingActionEnum(
                            ShippingActionEnum.readOrderForShipper
                        )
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
                    coordinatorOrgCompanyName: Optional("coordinator_org_company_name"),
                    coordinatorOrgHandle: Optional("coordinator_org_handle"),
                    coordinatorShipperAccounts: Optional([
                        Account1(
                            id: "_id",
                            createdByOrgId: "created_by_org_id",
                            createdByUserId: "created_by_user_id",
                            name: "name",
                            schemaVersion: 1
                        )
                    ]),
                    coordinatorTaskListsToApplyAtOrderStagingExpanded: Optional([
                        TaskListToApplyToOrderExpanded(
                            taskListToApply: TaskListToApplyToOrder1(
                                taskListId: "task_list_id"
                            )
                        )
                    ]),
                    notificationIntentsAdHoc: Optional([
                        NotificationIntentAdHoc1(
                            id: "_id",
                            contactId: "contact_id",
                            createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                            createdByOrgId: "created_by_org_id",
                            createdByUserId: "created_by_user_id",
                            schemaVersion: 1
                        )
                    ]),
                    offChrtShipperOrgCompanyName: Optional("off_chrt_shipper_org_company_name"),
                    order: OrderLimitedForProvider1(
                        id: "_id",
                        createdByOrgId: "created_by_org_id",
                        draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        schemaVersion: 1,
                        shortId: "1234-5678"
                    ),
                    providerRoles: [
                        OrderProviderRoleEnum.coordinator
                    ],
                    shipperOrgCompanyName: Optional("shipper_org_company_name"),
                    taskGroupsExpanded: Optional([
                        TaskGroupExpanded(
                            executorDepartments: Optional([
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
                            taskGroup: TaskGroup1(
                                id: "_id",
                                createdByOrgId: "created_by_org_id",
                                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                orderId: "order_id",
                                orderShortId: "1234-5678",
                                schemaVersion: 1,
                                shortId: "123-456-789",
                                taskGroupType: TaskGroupTypeEnum1.chrtGroundProvider
                            ),
                            tasksExpanded: Optional([
                                TaskExpanded(
                                    cargos: Optional([
                                        CargoExpanded(
                                            cargo: Cargo1(
                                                id: "_id",
                                                cargoType: CargoTypeEnum1.spareParts,
                                                createdByOrgId: "created_by_org_id",
                                                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                                orderId: "order_id",
                                                orderShortId: "1234-5678",
                                                schemaVersion: 1
                                            )
                                        )
                                    ]),
                                    task: Task1(
                                        id: "_id",
                                        createdByOrgId: "created_by_org_id",
                                        draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                        orderId: "order_id",
                                        orderShortId: "1234-5678",
                                        schemaVersion: 1,
                                        shortId: "12345-67890",
                                        taskGroupId: "task_group_id"
                                    ),
                                    taskArtifacts: Optional([
                                        TaskArtifact1(
                                            id: "_id",
                                            createdByOrgId: "created_by_org_id",
                                            draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                            orderId: "order_id",
                                            orderShortId: "1234-5678",
                                            schemaVersion: 1,
                                            taskGroupId: "task_group_id",
                                            taskId: "task_id",
                                            type: TaskArtifactTypeEnum1.image
                                        )
                                    ])
                                )
                            ])
                        )
                    ]),
                    unassignedCargos: Optional([
                        CargoExpanded(
                            cargo: Cargo1(
                                id: "_id",
                                cargoType: CargoTypeEnum1.spareParts,
                                createdByOrgId: "created_by_org_id",
                                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                orderId: "order_id",
                                orderShortId: "1234-5678",
                                schemaVersion: 1
                            )
                        )
                    ])
                )
            ],
            totalCount: 1
        )
        let response = try await client.shipping.orders.expanded.listForProviderOperatorsV1(
            providerRole: .all,
            filterExecutorTaskGroupStatus: [
                .draft
            ],
            sortBy: .draftStartedAtTimestamp,
            sortOrder: .asc,
            page: 1,
            pageSize: 1,
            search: "search",
            filterOrderIds: [
                "filter_order_ids"
            ],
            filterStatus: [
                .draft
            ],
            filterServiceLine: [
                .onDemand
            ],
            filterOrderClassificationByTaskGroupType: [
                .chrtGroundProvider
            ],
            filterAwbNumber: "filter_awb_number",
            filterHasInvoice: true,
            filterDraftStartedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterDraftStartedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterStagedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterStagedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterInProgressAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterInProgressAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCompletedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCompletedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterLastDeliveryTaskCompletedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterLastDeliveryTaskCompletedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCancelledAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCancelledAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterExceptionAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterExceptionAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterExecutorOrgId: "filter_executor_org_id",
            filterExecutorDepartmentIds: [
                "filter_executor_department_ids"
            ],
            filterOffChrtExecutorOrgDataId: "filter_off_chrt_executor_org_data_id",
            filterCoordinatorOrgId: "filter_coordinator_org_id",
            filterShipperOrgId: "filter_shipper_org_id",
            filterOffChrtShipperOrgDataId: "filter_off_chrt_shipper_org_data_id",
            filterCoordinatorShipperAccountIds: [
                "filter_coordinator_shipper_account_ids"
            ],
            filterCoordinatorDepartmentIds: [
                "filter_coordinator_department_ids"
            ],
            filterCoordinatorAssignedUserIds: [
                "filter_coordinator_assigned_user_ids"
            ],
            filterCoordinatorLabels: [
                "filter_coordinator_labels"
            ],
            request: OrderAndTaskGroupExpandedReq(

            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listForProviderOperatorsV21() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "applied_time_bounds": {
                    "order": {
                      "cancelled_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "cancelled_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "cancelled_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "completed_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "completed_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "completed_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "draft_started_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "draft_started_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "draft_started_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "exception_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "exception_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "exception_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "in_progress_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "in_progress_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "in_progress_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "last_delivery_task_completed_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "last_delivery_task_completed_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "last_delivery_task_completed_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "staged_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "staged_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "staged_at_timestamp_lte": "2024-01-15T09:30:00Z"
                    },
                    "planned_window": {
                      "end": "2024-01-15T09:30:00Z",
                      "mode": "overlaps",
                      "start": "2024-01-15T09:30:00Z"
                    },
                    "recorded_event": {
                      "end": "2024-01-15T09:30:00Z",
                      "event": "draft_started",
                      "start": "2024-01-15T09:30:00Z"
                    }
                  },
                  "items": [
                    {
                      "allowed_actions": [
                        "readOrderForShipper"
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
                      "coordinator_org_company_name": "coordinator_org_company_name",
                      "coordinator_org_handle": "coordinator_org_handle",
                      "coordinator_shipper_accounts": [
                        {
                          "_id": "_id",
                          "created_by_org_id": "created_by_org_id",
                          "created_by_user_id": "created_by_user_id",
                          "name": "name",
                          "schema_version": 1
                        }
                      ],
                      "coordinator_task_lists_to_apply_at_order_staging_expanded": [
                        {
                          "task_list_to_apply": {
                            "task_list_id": "task_list_id"
                          }
                        }
                      ],
                      "notification_intents_ad_hoc": [
                        {
                          "_id": "_id",
                          "contact_id": "contact_id",
                          "created_at_timestamp": "2024-01-15T09:30:00Z",
                          "created_by_org_id": "created_by_org_id",
                          "created_by_user_id": "created_by_user_id",
                          "schema_version": 1
                        }
                      ],
                      "off_chrt_shipper_org_company_name": "off_chrt_shipper_org_company_name",
                      "order": {
                        "_id": "_id",
                        "created_by_org_id": "created_by_org_id",
                        "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                        "schema_version": 1,
                        "short_id": "1234-5678"
                      },
                      "provider_roles": [
                        "coordinator"
                      ],
                      "shipper_org_company_name": "shipper_org_company_name",
                      "task_groups_expanded": [
                        {
                          "executor_departments": [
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
                          "task_group": {
                            "_id": "_id",
                            "created_by_org_id": "created_by_org_id",
                            "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                            "order_id": "order_id",
                            "order_short_id": "1234-5678",
                            "schema_version": 1,
                            "short_id": "123-456-789",
                            "task_group_type": "chrt_ground_provider"
                          },
                          "tasks_expanded": [
                            {
                              "cargos": [
                                {
                                  "cargo": {
                                    "_id": "_id",
                                    "cargo_type": "spare_parts",
                                    "created_by_org_id": "created_by_org_id",
                                    "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                                    "order_id": "order_id",
                                    "order_short_id": "1234-5678",
                                    "schema_version": 1
                                  }
                                }
                              ],
                              "task": {
                                "_id": "_id",
                                "created_by_org_id": "created_by_org_id",
                                "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                                "order_id": "order_id",
                                "order_short_id": "1234-5678",
                                "schema_version": 1,
                                "short_id": "12345-67890",
                                "task_group_id": "task_group_id"
                              },
                              "task_artifacts": [
                                {
                                  "_id": "_id",
                                  "created_by_org_id": "created_by_org_id",
                                  "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                                  "order_id": "order_id",
                                  "order_short_id": "1234-5678",
                                  "schema_version": 1,
                                  "task_group_id": "task_group_id",
                                  "task_id": "task_id",
                                  "type": "image"
                                }
                              ]
                            }
                          ]
                        }
                      ],
                      "unassigned_cargos": [
                        {
                          "cargo": {
                            "_id": "_id",
                            "cargo_type": "spare_parts",
                            "created_by_org_id": "created_by_org_id",
                            "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                            "order_id": "order_id",
                            "order_short_id": "1234-5678",
                            "schema_version": 1
                          }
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
        let expectedResponse = OrdersForProvidersExecutionRes(
            appliedTimeBounds: OrdersForProvidersExecutionTimes(
                order: Optional(OrdersForProvidersOrderTimes(
                    cancelledAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    cancelledAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    cancelledAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    completedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    completedAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    completedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    draftStartedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    draftStartedAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    draftStartedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    exceptionAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    exceptionAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    exceptionAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    inProgressAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    inProgressAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    inProgressAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastDeliveryTaskCompletedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastDeliveryTaskCompletedAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastDeliveryTaskCompletedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    stagedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    stagedAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    stagedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601))
                )),
                plannedWindow: Optional(OrdersForProvidersPlannedWindowTimes(
                    end: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    mode: OrdersForProvidersPlannedWindowMode.overlaps,
                    start: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                recordedEvent: Optional(OrdersForProvidersTaskEventTimes(
                    end: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    event: OrdersForProvidersTaskEvent.draftStarted,
                    start: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ))
            ),
            items: [
                OrderExpandedForProvider(
                    allowedActions: Optional([
                        OrderExpandedForProviderAllowedActionsItem.shippingActionEnum(
                            ShippingActionEnum.readOrderForShipper
                        )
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
                    coordinatorOrgCompanyName: Optional("coordinator_org_company_name"),
                    coordinatorOrgHandle: Optional("coordinator_org_handle"),
                    coordinatorShipperAccounts: Optional([
                        Account1(
                            id: "_id",
                            createdByOrgId: "created_by_org_id",
                            createdByUserId: "created_by_user_id",
                            name: "name",
                            schemaVersion: 1
                        )
                    ]),
                    coordinatorTaskListsToApplyAtOrderStagingExpanded: Optional([
                        TaskListToApplyToOrderExpanded(
                            taskListToApply: TaskListToApplyToOrder1(
                                taskListId: "task_list_id"
                            )
                        )
                    ]),
                    notificationIntentsAdHoc: Optional([
                        NotificationIntentAdHoc1(
                            id: "_id",
                            contactId: "contact_id",
                            createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                            createdByOrgId: "created_by_org_id",
                            createdByUserId: "created_by_user_id",
                            schemaVersion: 1
                        )
                    ]),
                    offChrtShipperOrgCompanyName: Optional("off_chrt_shipper_org_company_name"),
                    order: OrderLimitedForProvider1(
                        id: "_id",
                        createdByOrgId: "created_by_org_id",
                        draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        schemaVersion: 1,
                        shortId: "1234-5678"
                    ),
                    providerRoles: [
                        OrderProviderRoleEnum.coordinator
                    ],
                    shipperOrgCompanyName: Optional("shipper_org_company_name"),
                    taskGroupsExpanded: Optional([
                        TaskGroupExpanded(
                            executorDepartments: Optional([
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
                            taskGroup: TaskGroup1(
                                id: "_id",
                                createdByOrgId: "created_by_org_id",
                                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                orderId: "order_id",
                                orderShortId: "1234-5678",
                                schemaVersion: 1,
                                shortId: "123-456-789",
                                taskGroupType: TaskGroupTypeEnum1.chrtGroundProvider
                            ),
                            tasksExpanded: Optional([
                                TaskExpanded(
                                    cargos: Optional([
                                        CargoExpanded(
                                            cargo: Cargo1(
                                                id: "_id",
                                                cargoType: CargoTypeEnum1.spareParts,
                                                createdByOrgId: "created_by_org_id",
                                                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                                orderId: "order_id",
                                                orderShortId: "1234-5678",
                                                schemaVersion: 1
                                            )
                                        )
                                    ]),
                                    task: Task1(
                                        id: "_id",
                                        createdByOrgId: "created_by_org_id",
                                        draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                        orderId: "order_id",
                                        orderShortId: "1234-5678",
                                        schemaVersion: 1,
                                        shortId: "12345-67890",
                                        taskGroupId: "task_group_id"
                                    ),
                                    taskArtifacts: Optional([
                                        TaskArtifact1(
                                            id: "_id",
                                            createdByOrgId: "created_by_org_id",
                                            draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                            orderId: "order_id",
                                            orderShortId: "1234-5678",
                                            schemaVersion: 1,
                                            taskGroupId: "task_group_id",
                                            taskId: "task_id",
                                            type: TaskArtifactTypeEnum1.image
                                        )
                                    ])
                                )
                            ])
                        )
                    ]),
                    unassignedCargos: Optional([
                        CargoExpanded(
                            cargo: Cargo1(
                                id: "_id",
                                cargoType: CargoTypeEnum1.spareParts,
                                createdByOrgId: "created_by_org_id",
                                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                orderId: "order_id",
                                orderShortId: "1234-5678",
                                schemaVersion: 1
                            )
                        )
                    ])
                )
            ],
            totalCount: 1
        )
        let response = try await client.shipping.orders.expanded.listForProviderOperatorsV2(
            request: .init(
                expand: OrderAndTaskGroupExpandedReq(

                ),
                page: OrdersForProvidersPage(

                )
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listForShipperOperatorsV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "items": [
                    {
                      "allowed_actions": [
                        "readOrderForShipper"
                      ],
                      "coordinator_org_company_name": "coordinator_org_company_name",
                      "coordinator_org_handle": "coordinator_org_handle",
                      "coordinator_shipper_accounts": [
                        {
                          "_id": "_id",
                          "created_by_org_id": "created_by_org_id",
                          "created_by_user_id": "created_by_user_id",
                          "name": "name",
                          "schema_version": 1
                        }
                      ],
                      "notification_intents_ad_hoc": [
                        {
                          "_id": "_id",
                          "contact_id": "contact_id",
                          "created_at_timestamp": "2024-01-15T09:30:00Z",
                          "created_by_org_id": "created_by_org_id",
                          "created_by_user_id": "created_by_user_id",
                          "schema_version": 1
                        }
                      ],
                      "off_chrt_shipper_org_company_name": "off_chrt_shipper_org_company_name",
                      "order": {
                        "_id": "_id",
                        "created_by_org_id": "created_by_org_id",
                        "created_by_user_id": "created_by_user_id",
                        "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                        "schema_version": 1,
                        "short_id": "1234-5678"
                      },
                      "shipper_org_company_name": "shipper_org_company_name",
                      "task_groups_expanded": [
                        {
                          "executor_departments": [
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
                          "task_group": {
                            "_id": "_id",
                            "created_by_org_id": "created_by_org_id",
                            "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                            "order_id": "order_id",
                            "order_short_id": "1234-5678",
                            "schema_version": 1,
                            "short_id": "123-456-789",
                            "task_group_type": "chrt_ground_provider"
                          },
                          "tasks_expanded": [
                            {
                              "cargos": [
                                {
                                  "cargo": {
                                    "_id": "_id",
                                    "cargo_type": "spare_parts",
                                    "created_by_org_id": "created_by_org_id",
                                    "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                                    "order_id": "order_id",
                                    "order_short_id": "1234-5678",
                                    "schema_version": 1
                                  }
                                }
                              ],
                              "task": {
                                "_id": "_id",
                                "created_by_org_id": "created_by_org_id",
                                "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                                "order_id": "order_id",
                                "order_short_id": "1234-5678",
                                "schema_version": 1,
                                "short_id": "12345-67890",
                                "task_group_id": "task_group_id"
                              },
                              "task_artifacts": [
                                {
                                  "_id": "_id",
                                  "created_by_org_id": "created_by_org_id",
                                  "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                                  "order_id": "order_id",
                                  "order_short_id": "1234-5678",
                                  "schema_version": 1,
                                  "task_group_id": "task_group_id",
                                  "task_id": "task_id",
                                  "type": "image"
                                }
                              ]
                            }
                          ]
                        }
                      ],
                      "unassigned_cargos": [
                        {
                          "cargo": {
                            "_id": "_id",
                            "cargo_type": "spare_parts",
                            "created_by_org_id": "created_by_org_id",
                            "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                            "order_id": "order_id",
                            "order_short_id": "1234-5678",
                            "schema_version": 1
                          }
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
        let expectedResponse = OrdersExpandedListForShipperRes(
            items: [
                OrderExpandedForShipper(
                    allowedActions: Optional([
                        OrderExpandedForShipperAllowedActionsItem.shippingActionEnum(
                            ShippingActionEnum.readOrderForShipper
                        )
                    ]),
                    coordinatorOrgCompanyName: Optional("coordinator_org_company_name"),
                    coordinatorOrgHandle: Optional("coordinator_org_handle"),
                    coordinatorShipperAccounts: Optional([
                        Account1(
                            id: "_id",
                            createdByOrgId: "created_by_org_id",
                            createdByUserId: "created_by_user_id",
                            name: "name",
                            schemaVersion: 1
                        )
                    ]),
                    notificationIntentsAdHoc: Optional([
                        NotificationIntentAdHoc1(
                            id: "_id",
                            contactId: "contact_id",
                            createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                            createdByOrgId: "created_by_org_id",
                            createdByUserId: "created_by_user_id",
                            schemaVersion: 1
                        )
                    ]),
                    offChrtShipperOrgCompanyName: Optional("off_chrt_shipper_org_company_name"),
                    order: OrderLimitedForShipper1(
                        id: "_id",
                        createdByOrgId: "created_by_org_id",
                        createdByUserId: "created_by_user_id",
                        draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        schemaVersion: 1,
                        shortId: "1234-5678"
                    ),
                    shipperOrgCompanyName: Optional("shipper_org_company_name"),
                    taskGroupsExpanded: Optional([
                        TaskGroupExpanded(
                            executorDepartments: Optional([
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
                            taskGroup: TaskGroup1(
                                id: "_id",
                                createdByOrgId: "created_by_org_id",
                                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                orderId: "order_id",
                                orderShortId: "1234-5678",
                                schemaVersion: 1,
                                shortId: "123-456-789",
                                taskGroupType: TaskGroupTypeEnum1.chrtGroundProvider
                            ),
                            tasksExpanded: Optional([
                                TaskExpanded(
                                    cargos: Optional([
                                        CargoExpanded(
                                            cargo: Cargo1(
                                                id: "_id",
                                                cargoType: CargoTypeEnum1.spareParts,
                                                createdByOrgId: "created_by_org_id",
                                                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                                orderId: "order_id",
                                                orderShortId: "1234-5678",
                                                schemaVersion: 1
                                            )
                                        )
                                    ]),
                                    task: Task1(
                                        id: "_id",
                                        createdByOrgId: "created_by_org_id",
                                        draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                        orderId: "order_id",
                                        orderShortId: "1234-5678",
                                        schemaVersion: 1,
                                        shortId: "12345-67890",
                                        taskGroupId: "task_group_id"
                                    ),
                                    taskArtifacts: Optional([
                                        TaskArtifact1(
                                            id: "_id",
                                            createdByOrgId: "created_by_org_id",
                                            draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                            orderId: "order_id",
                                            orderShortId: "1234-5678",
                                            schemaVersion: 1,
                                            taskGroupId: "task_group_id",
                                            taskId: "task_id",
                                            type: TaskArtifactTypeEnum1.image
                                        )
                                    ])
                                )
                            ])
                        )
                    ]),
                    unassignedCargos: Optional([
                        CargoExpanded(
                            cargo: Cargo1(
                                id: "_id",
                                cargoType: CargoTypeEnum1.spareParts,
                                createdByOrgId: "created_by_org_id",
                                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                orderId: "order_id",
                                orderShortId: "1234-5678",
                                schemaVersion: 1
                            )
                        )
                    ])
                )
            ],
            totalCount: 1
        )
        let response = try await client.shipping.orders.expanded.listForShipperOperatorsV1(
            sortBy: .draftStartedAtTimestamp,
            sortOrder: .asc,
            page: 1,
            pageSize: 1,
            search: "search",
            filterOrderIds: [
                "filter_order_ids"
            ],
            filterStatus: [
                .draft
            ],
            filterServiceLine: [
                .onDemand
            ],
            filterOrderClassificationByTaskGroupType: [
                .chrtGroundProvider
            ],
            filterAwbNumber: "filter_awb_number",
            filterHasInvoice: true,
            filterDraftStartedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterDraftStartedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterStagedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterStagedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterInProgressAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterInProgressAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCompletedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCompletedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterLastDeliveryTaskCompletedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterLastDeliveryTaskCompletedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCancelledAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCancelledAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterExceptionAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterExceptionAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterExecutorOrgId: "filter_executor_org_id",
            filterCoordinatorOrgId: "filter_coordinator_org_id",
            request: OrderAndTaskGroupExpandedReq(

            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func searchByTaskForProviderOperatorsV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "applied_time_bounds": {
                    "order": {
                      "cancelled_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "cancelled_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "cancelled_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "completed_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "completed_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "completed_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "draft_started_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "draft_started_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "draft_started_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "exception_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "exception_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "exception_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "in_progress_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "in_progress_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "in_progress_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "last_delivery_task_completed_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "last_delivery_task_completed_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "last_delivery_task_completed_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "staged_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "staged_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "staged_at_timestamp_lte": "2024-01-15T09:30:00Z"
                    },
                    "planned_window": {
                      "end": "2024-01-15T09:30:00Z",
                      "mode": "overlaps",
                      "start": "2024-01-15T09:30:00Z"
                    },
                    "recorded_event": {
                      "end": "2024-01-15T09:30:00Z",
                      "event": "draft_started",
                      "start": "2024-01-15T09:30:00Z"
                    }
                  },
                  "items": [
                    {
                      "allowed_actions": [
                        "readOrderForShipper"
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
                      "coordinator_org_company_name": "coordinator_org_company_name",
                      "coordinator_org_handle": "coordinator_org_handle",
                      "coordinator_shipper_accounts": [
                        {
                          "_id": "_id",
                          "created_by_org_id": "created_by_org_id",
                          "created_by_user_id": "created_by_user_id",
                          "name": "name",
                          "schema_version": 1
                        }
                      ],
                      "coordinator_task_lists_to_apply_at_order_staging_expanded": [
                        {
                          "task_list_to_apply": {
                            "task_list_id": "task_list_id"
                          }
                        }
                      ],
                      "notification_intents_ad_hoc": [
                        {
                          "_id": "_id",
                          "contact_id": "contact_id",
                          "created_at_timestamp": "2024-01-15T09:30:00Z",
                          "created_by_org_id": "created_by_org_id",
                          "created_by_user_id": "created_by_user_id",
                          "schema_version": 1
                        }
                      ],
                      "off_chrt_shipper_org_company_name": "off_chrt_shipper_org_company_name",
                      "order": {
                        "_id": "_id",
                        "created_by_org_id": "created_by_org_id",
                        "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                        "schema_version": 1,
                        "short_id": "1234-5678"
                      },
                      "provider_roles": [
                        "coordinator"
                      ],
                      "shipper_org_company_name": "shipper_org_company_name",
                      "task_groups_expanded": [
                        {
                          "executor_departments": [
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
                          "task_group": {
                            "_id": "_id",
                            "created_by_org_id": "created_by_org_id",
                            "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                            "order_id": "order_id",
                            "order_short_id": "1234-5678",
                            "schema_version": 1,
                            "short_id": "123-456-789",
                            "task_group_type": "chrt_ground_provider"
                          },
                          "tasks_expanded": [
                            {
                              "cargos": [
                                {
                                  "cargo": {
                                    "_id": "_id",
                                    "cargo_type": "spare_parts",
                                    "created_by_org_id": "created_by_org_id",
                                    "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                                    "order_id": "order_id",
                                    "order_short_id": "1234-5678",
                                    "schema_version": 1
                                  }
                                }
                              ],
                              "task": {
                                "_id": "_id",
                                "created_by_org_id": "created_by_org_id",
                                "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                                "order_id": "order_id",
                                "order_short_id": "1234-5678",
                                "schema_version": 1,
                                "short_id": "12345-67890",
                                "task_group_id": "task_group_id"
                              },
                              "task_artifacts": [
                                {
                                  "_id": "_id",
                                  "created_by_org_id": "created_by_org_id",
                                  "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                                  "order_id": "order_id",
                                  "order_short_id": "1234-5678",
                                  "schema_version": 1,
                                  "task_group_id": "task_group_id",
                                  "task_id": "task_id",
                                  "type": "image"
                                }
                              ]
                            }
                          ]
                        }
                      ],
                      "unassigned_cargos": [
                        {
                          "cargo": {
                            "_id": "_id",
                            "cargo_type": "spare_parts",
                            "created_by_org_id": "created_by_org_id",
                            "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                            "order_id": "order_id",
                            "order_short_id": "1234-5678",
                            "schema_version": 1
                          }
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
        let expectedResponse = OrdersForProvidersExecutionRes(
            appliedTimeBounds: OrdersForProvidersExecutionTimes(
                order: Optional(OrdersForProvidersOrderTimes(
                    cancelledAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    cancelledAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    cancelledAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    completedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    completedAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    completedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    draftStartedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    draftStartedAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    draftStartedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    exceptionAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    exceptionAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    exceptionAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    inProgressAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    inProgressAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    inProgressAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastDeliveryTaskCompletedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastDeliveryTaskCompletedAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastDeliveryTaskCompletedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    stagedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    stagedAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    stagedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601))
                )),
                plannedWindow: Optional(OrdersForProvidersPlannedWindowTimes(
                    end: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    mode: OrdersForProvidersPlannedWindowMode.overlaps,
                    start: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                recordedEvent: Optional(OrdersForProvidersTaskEventTimes(
                    end: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    event: OrdersForProvidersTaskEvent.draftStarted,
                    start: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ))
            ),
            items: [
                OrderExpandedForProvider(
                    allowedActions: Optional([
                        OrderExpandedForProviderAllowedActionsItem.shippingActionEnum(
                            ShippingActionEnum.readOrderForShipper
                        )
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
                    coordinatorOrgCompanyName: Optional("coordinator_org_company_name"),
                    coordinatorOrgHandle: Optional("coordinator_org_handle"),
                    coordinatorShipperAccounts: Optional([
                        Account1(
                            id: "_id",
                            createdByOrgId: "created_by_org_id",
                            createdByUserId: "created_by_user_id",
                            name: "name",
                            schemaVersion: 1
                        )
                    ]),
                    coordinatorTaskListsToApplyAtOrderStagingExpanded: Optional([
                        TaskListToApplyToOrderExpanded(
                            taskListToApply: TaskListToApplyToOrder1(
                                taskListId: "task_list_id"
                            )
                        )
                    ]),
                    notificationIntentsAdHoc: Optional([
                        NotificationIntentAdHoc1(
                            id: "_id",
                            contactId: "contact_id",
                            createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                            createdByOrgId: "created_by_org_id",
                            createdByUserId: "created_by_user_id",
                            schemaVersion: 1
                        )
                    ]),
                    offChrtShipperOrgCompanyName: Optional("off_chrt_shipper_org_company_name"),
                    order: OrderLimitedForProvider1(
                        id: "_id",
                        createdByOrgId: "created_by_org_id",
                        draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        schemaVersion: 1,
                        shortId: "1234-5678"
                    ),
                    providerRoles: [
                        OrderProviderRoleEnum.coordinator
                    ],
                    shipperOrgCompanyName: Optional("shipper_org_company_name"),
                    taskGroupsExpanded: Optional([
                        TaskGroupExpanded(
                            executorDepartments: Optional([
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
                            taskGroup: TaskGroup1(
                                id: "_id",
                                createdByOrgId: "created_by_org_id",
                                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                orderId: "order_id",
                                orderShortId: "1234-5678",
                                schemaVersion: 1,
                                shortId: "123-456-789",
                                taskGroupType: TaskGroupTypeEnum1.chrtGroundProvider
                            ),
                            tasksExpanded: Optional([
                                TaskExpanded(
                                    cargos: Optional([
                                        CargoExpanded(
                                            cargo: Cargo1(
                                                id: "_id",
                                                cargoType: CargoTypeEnum1.spareParts,
                                                createdByOrgId: "created_by_org_id",
                                                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                                orderId: "order_id",
                                                orderShortId: "1234-5678",
                                                schemaVersion: 1
                                            )
                                        )
                                    ]),
                                    task: Task1(
                                        id: "_id",
                                        createdByOrgId: "created_by_org_id",
                                        draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                        orderId: "order_id",
                                        orderShortId: "1234-5678",
                                        schemaVersion: 1,
                                        shortId: "12345-67890",
                                        taskGroupId: "task_group_id"
                                    ),
                                    taskArtifacts: Optional([
                                        TaskArtifact1(
                                            id: "_id",
                                            createdByOrgId: "created_by_org_id",
                                            draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                            orderId: "order_id",
                                            orderShortId: "1234-5678",
                                            schemaVersion: 1,
                                            taskGroupId: "task_group_id",
                                            taskId: "task_id",
                                            type: TaskArtifactTypeEnum1.image
                                        )
                                    ])
                                )
                            ])
                        )
                    ]),
                    unassignedCargos: Optional([
                        CargoExpanded(
                            cargo: Cargo1(
                                id: "_id",
                                cargoType: CargoTypeEnum1.spareParts,
                                createdByOrgId: "created_by_org_id",
                                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                orderId: "order_id",
                                orderShortId: "1234-5678",
                                schemaVersion: 1
                            )
                        )
                    ])
                )
            ],
            totalCount: 1
        )
        let response = try await client.shipping.orders.expanded.searchByTaskForProviderOperatorsV1(
            request: .init(
                expand: OrderAndTaskGroupExpandedReq(

                ),
                page: OrdersForProvidersPage(

                ),
                search: "search"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func searchForProviderOperatorsV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "applied_time_bounds": {
                    "order": {
                      "cancelled_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "cancelled_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "cancelled_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "completed_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "completed_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "completed_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "draft_started_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "draft_started_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "draft_started_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "exception_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "exception_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "exception_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "in_progress_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "in_progress_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "in_progress_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "last_delivery_task_completed_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "last_delivery_task_completed_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "last_delivery_task_completed_at_timestamp_lte": "2024-01-15T09:30:00Z",
                      "staged_at_timestamp_gte": "2024-01-15T09:30:00Z",
                      "staged_at_timestamp_lt": "2024-01-15T09:30:00Z",
                      "staged_at_timestamp_lte": "2024-01-15T09:30:00Z"
                    },
                    "planned_window": {
                      "end": "2024-01-15T09:30:00Z",
                      "mode": "overlaps",
                      "start": "2024-01-15T09:30:00Z"
                    },
                    "recorded_event": {
                      "end": "2024-01-15T09:30:00Z",
                      "event": "draft_started",
                      "start": "2024-01-15T09:30:00Z"
                    }
                  },
                  "items": [
                    {
                      "allowed_actions": [
                        "readOrderForShipper"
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
                      "coordinator_org_company_name": "coordinator_org_company_name",
                      "coordinator_org_handle": "coordinator_org_handle",
                      "coordinator_shipper_accounts": [
                        {
                          "_id": "_id",
                          "created_by_org_id": "created_by_org_id",
                          "created_by_user_id": "created_by_user_id",
                          "name": "name",
                          "schema_version": 1
                        }
                      ],
                      "coordinator_task_lists_to_apply_at_order_staging_expanded": [
                        {
                          "task_list_to_apply": {
                            "task_list_id": "task_list_id"
                          }
                        }
                      ],
                      "notification_intents_ad_hoc": [
                        {
                          "_id": "_id",
                          "contact_id": "contact_id",
                          "created_at_timestamp": "2024-01-15T09:30:00Z",
                          "created_by_org_id": "created_by_org_id",
                          "created_by_user_id": "created_by_user_id",
                          "schema_version": 1
                        }
                      ],
                      "off_chrt_shipper_org_company_name": "off_chrt_shipper_org_company_name",
                      "order": {
                        "_id": "_id",
                        "created_by_org_id": "created_by_org_id",
                        "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                        "schema_version": 1,
                        "short_id": "1234-5678"
                      },
                      "provider_roles": [
                        "coordinator"
                      ],
                      "shipper_org_company_name": "shipper_org_company_name",
                      "task_groups_expanded": [
                        {
                          "executor_departments": [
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
                          "task_group": {
                            "_id": "_id",
                            "created_by_org_id": "created_by_org_id",
                            "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                            "order_id": "order_id",
                            "order_short_id": "1234-5678",
                            "schema_version": 1,
                            "short_id": "123-456-789",
                            "task_group_type": "chrt_ground_provider"
                          },
                          "tasks_expanded": [
                            {
                              "cargos": [
                                {
                                  "cargo": {
                                    "_id": "_id",
                                    "cargo_type": "spare_parts",
                                    "created_by_org_id": "created_by_org_id",
                                    "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                                    "order_id": "order_id",
                                    "order_short_id": "1234-5678",
                                    "schema_version": 1
                                  }
                                }
                              ],
                              "task": {
                                "_id": "_id",
                                "created_by_org_id": "created_by_org_id",
                                "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                                "order_id": "order_id",
                                "order_short_id": "1234-5678",
                                "schema_version": 1,
                                "short_id": "12345-67890",
                                "task_group_id": "task_group_id"
                              },
                              "task_artifacts": [
                                {
                                  "_id": "_id",
                                  "created_by_org_id": "created_by_org_id",
                                  "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                                  "order_id": "order_id",
                                  "order_short_id": "1234-5678",
                                  "schema_version": 1,
                                  "task_group_id": "task_group_id",
                                  "task_id": "task_id",
                                  "type": "image"
                                }
                              ]
                            }
                          ]
                        }
                      ],
                      "unassigned_cargos": [
                        {
                          "cargo": {
                            "_id": "_id",
                            "cargo_type": "spare_parts",
                            "created_by_org_id": "created_by_org_id",
                            "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                            "order_id": "order_id",
                            "order_short_id": "1234-5678",
                            "schema_version": 1
                          }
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
        let expectedResponse = OrdersForProvidersExecutionRes(
            appliedTimeBounds: OrdersForProvidersExecutionTimes(
                order: Optional(OrdersForProvidersOrderTimes(
                    cancelledAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    cancelledAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    cancelledAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    completedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    completedAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    completedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    draftStartedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    draftStartedAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    draftStartedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    exceptionAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    exceptionAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    exceptionAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    inProgressAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    inProgressAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    inProgressAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastDeliveryTaskCompletedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastDeliveryTaskCompletedAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastDeliveryTaskCompletedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    stagedAtTimestampGte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    stagedAtTimestampLt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    stagedAtTimestampLte: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601))
                )),
                plannedWindow: Optional(OrdersForProvidersPlannedWindowTimes(
                    end: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    mode: OrdersForProvidersPlannedWindowMode.overlaps,
                    start: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                recordedEvent: Optional(OrdersForProvidersTaskEventTimes(
                    end: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    event: OrdersForProvidersTaskEvent.draftStarted,
                    start: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ))
            ),
            items: [
                OrderExpandedForProvider(
                    allowedActions: Optional([
                        OrderExpandedForProviderAllowedActionsItem.shippingActionEnum(
                            ShippingActionEnum.readOrderForShipper
                        )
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
                    coordinatorOrgCompanyName: Optional("coordinator_org_company_name"),
                    coordinatorOrgHandle: Optional("coordinator_org_handle"),
                    coordinatorShipperAccounts: Optional([
                        Account1(
                            id: "_id",
                            createdByOrgId: "created_by_org_id",
                            createdByUserId: "created_by_user_id",
                            name: "name",
                            schemaVersion: 1
                        )
                    ]),
                    coordinatorTaskListsToApplyAtOrderStagingExpanded: Optional([
                        TaskListToApplyToOrderExpanded(
                            taskListToApply: TaskListToApplyToOrder1(
                                taskListId: "task_list_id"
                            )
                        )
                    ]),
                    notificationIntentsAdHoc: Optional([
                        NotificationIntentAdHoc1(
                            id: "_id",
                            contactId: "contact_id",
                            createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                            createdByOrgId: "created_by_org_id",
                            createdByUserId: "created_by_user_id",
                            schemaVersion: 1
                        )
                    ]),
                    offChrtShipperOrgCompanyName: Optional("off_chrt_shipper_org_company_name"),
                    order: OrderLimitedForProvider1(
                        id: "_id",
                        createdByOrgId: "created_by_org_id",
                        draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        schemaVersion: 1,
                        shortId: "1234-5678"
                    ),
                    providerRoles: [
                        OrderProviderRoleEnum.coordinator
                    ],
                    shipperOrgCompanyName: Optional("shipper_org_company_name"),
                    taskGroupsExpanded: Optional([
                        TaskGroupExpanded(
                            executorDepartments: Optional([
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
                            taskGroup: TaskGroup1(
                                id: "_id",
                                createdByOrgId: "created_by_org_id",
                                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                orderId: "order_id",
                                orderShortId: "1234-5678",
                                schemaVersion: 1,
                                shortId: "123-456-789",
                                taskGroupType: TaskGroupTypeEnum1.chrtGroundProvider
                            ),
                            tasksExpanded: Optional([
                                TaskExpanded(
                                    cargos: Optional([
                                        CargoExpanded(
                                            cargo: Cargo1(
                                                id: "_id",
                                                cargoType: CargoTypeEnum1.spareParts,
                                                createdByOrgId: "created_by_org_id",
                                                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                                orderId: "order_id",
                                                orderShortId: "1234-5678",
                                                schemaVersion: 1
                                            )
                                        )
                                    ]),
                                    task: Task1(
                                        id: "_id",
                                        createdByOrgId: "created_by_org_id",
                                        draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                        orderId: "order_id",
                                        orderShortId: "1234-5678",
                                        schemaVersion: 1,
                                        shortId: "12345-67890",
                                        taskGroupId: "task_group_id"
                                    ),
                                    taskArtifacts: Optional([
                                        TaskArtifact1(
                                            id: "_id",
                                            createdByOrgId: "created_by_org_id",
                                            draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                            orderId: "order_id",
                                            orderShortId: "1234-5678",
                                            schemaVersion: 1,
                                            taskGroupId: "task_group_id",
                                            taskId: "task_id",
                                            type: TaskArtifactTypeEnum1.image
                                        )
                                    ])
                                )
                            ])
                        )
                    ]),
                    unassignedCargos: Optional([
                        CargoExpanded(
                            cargo: Cargo1(
                                id: "_id",
                                cargoType: CargoTypeEnum1.spareParts,
                                createdByOrgId: "created_by_org_id",
                                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                orderId: "order_id",
                                orderShortId: "1234-5678",
                                schemaVersion: 1
                            )
                        )
                    ])
                )
            ],
            totalCount: 1
        )
        let response = try await client.shipping.orders.expanded.searchForProviderOperatorsV1(
            request: .init(
                expand: OrderAndTaskGroupExpandedReq(

                ),
                page: OrdersForProvidersPage(

                ),
                search: "search"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}