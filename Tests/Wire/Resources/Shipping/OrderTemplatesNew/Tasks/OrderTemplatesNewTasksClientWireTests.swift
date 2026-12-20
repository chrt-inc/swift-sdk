import Foundation
import Testing
import Chrt

@Suite("OrderTemplatesNewTasksClient Wire Tests") struct OrderTemplatesNewTasksClientWireTests {
    @Test func putCargoAssociationsV11() async throws -> Void {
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
        let response = try await client.shipping.orderTemplatesNew.tasks.putCargoAssociationsV1(
            orderTemplateId: "order_template_id",
            taskKey: "task_key",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func putMoveV11() async throws -> Void {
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
        let response = try await client.shipping.orderTemplatesNew.tasks.putMoveV1(
            orderTemplateId: "order_template_id",
            taskKey: "task_key",
            request: .init(targetTaskGroupKey: "target_task_group_key"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func putReorderV11() async throws -> Void {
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
        let response = try await client.shipping.orderTemplatesNew.tasks.putReorderV1(
            orderTemplateId: "order_template_id",
            taskGroupKey: "task_group_key",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func postCreateV11() async throws -> Void {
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
        let response = try await client.shipping.orderTemplatesNew.tasks.postCreateV1(
            orderTemplateId: "order_template_id",
            taskGroupKey: "task_group_key",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteV11() async throws -> Void {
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
        let response = try await client.shipping.orderTemplatesNew.tasks.deleteV1(
            orderTemplateId: "order_template_id",
            taskKey: "task_key",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func patchUpdateV11() async throws -> Void {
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
        let response = try await client.shipping.orderTemplatesNew.tasks.patchUpdateV1(
            orderTemplateId: "order_template_id",
            taskKey: "task_key",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}