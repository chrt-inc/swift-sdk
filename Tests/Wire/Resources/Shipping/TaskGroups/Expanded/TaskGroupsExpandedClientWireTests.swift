import Foundation
import Testing
import Chrt

@Suite("TaskGroupsExpandedClient Wire Tests") struct TaskGroupsExpandedClientWireTests {
    @Test func forDriverV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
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
                    "archived_at_timestamp": "2024-01-15T09:30:00Z",
                    "auto_assign_enabled": true,
                    "available_according_to_driver": true,
                    "available_according_to_operators": true,
                    "email_address_primary": "email_address_primary",
                    "email_address_secondary": "email_address_secondary",
                    "first_name": "first_name",
                    "last_name": "last_name",
                    "last_seen_at_location": {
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
                      "id": 1,
                      "type": "Feature"
                    },
                    "last_seen_at_location_city": "last_seen_at_location_city",
                    "last_seen_at_location_large_city": "last_seen_at_location_large_city",
                    "last_seen_at_timestamp": "2024-01-15T09:30:00Z",
                    "org_id": "org_id",
                    "phone_number_primary": "phone_number_primary",
                    "phone_number_secondary": "phone_number_secondary",
                    "schema_version": 1,
                    "status": "unassigned",
                    "user_id": "user_id",
                    "vehicle_types": [
                      "sedan"
                    ],
                    "waiting": true
                  },
                  "executor_departments": [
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
                    "cancelled_at_timestamp": "2024-01-15T09:30:00Z",
                    "completed_at_timestamp": "2024-01-15T09:30:00Z",
                    "coordinator_org_id": "coordinator_org_id",
                    "coordinator_setup_notes": "coordinator_setup_notes",
                    "created_by_org_id": "created_by_org_id",
                    "created_by_user_id": "created_by_user_id",
                    "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                    "driver_id": "driver_id",
                    "exception_at_timestamp": "2024-01-15T09:30:00Z",
                    "executor_org_id": "executor_org_id",
                    "flight_leg_ids": [
                      "flight_leg_ids"
                    ],
                    "flight_setup_notes": "flight_setup_notes",
                    "in_progress_at_timestamp": "2024-01-15T09:30:00Z",
                    "messages": [
                      {
                        "message": "message",
                        "org_id": "org_id",
                        "timestamp": "2024-01-15T09:30:00Z",
                        "user_id": "user_id"
                      }
                    ],
                    "mileage_estimated": 1.1,
                    "off_chrt_executor_org_data_id": "off_chrt_executor_org_data_id",
                    "off_chrt_shipper_org_data_id": "off_chrt_shipper_org_data_id",
                    "order_id": "order_id",
                    "order_off_chrt_reference_id": "order_off_chrt_reference_id",
                    "order_short_id": "1234-5678",
                    "schema_version": 1,
                    "shipper_org_id": "shipper_org_id",
                    "short_id": "123-456-789",
                    "skipped_at_timestamp": "2024-01-15T09:30:00Z",
                    "staged_at_timestamp": "2024-01-15T09:30:00Z",
                    "status": "draft",
                    "task_group_s3_object_metadata_ids": [
                      "task_group_s3_object_metadata_ids"
                    ],
                    "task_group_type": "chrt_ground_provider",
                    "task_ids": [
                      "task_ids"
                    ],
                    "vehicle_type": "sedan",
                    "wait_time_total_minutes": 1.1
                  },
                  "tasks_expanded": [
                    {
                      "allowed_actions": [
                        "readOrderForShipper"
                      ],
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
                      "contacts": [
                        {
                          "_id": "_id",
                          "created_by_org_id": "created_by_org_id",
                          "name": "name",
                          "schema_version": 1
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
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TaskGroupExpanded(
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
                    archivedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    autoAssignEnabled: Optional(true),
                    availableAccordingToDriver: Optional(true),
                    availableAccordingToOperators: Optional(true),
                    emailAddressPrimary: Optional("email_address_primary"),
                    emailAddressSecondary: Optional("email_address_secondary"),
                    firstName: Optional("first_name"),
                    lastName: Optional("last_name"),
                    lastSeenAtLocation: Optional(LocationFeature(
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
                        id: Optional(Id.int(
                            1
                        )),
                        type: .feature
                    )),
                    lastSeenAtLocationCity: Optional("last_seen_at_location_city"),
                    lastSeenAtLocationLargeCity: Optional("last_seen_at_location_large_city"),
                    lastSeenAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    orgId: "org_id",
                    phoneNumberPrimary: Optional("phone_number_primary"),
                    phoneNumberSecondary: Optional("phone_number_secondary"),
                    schemaVersion: 1,
                    status: Optional(DriverStatusEnum.unassigned),
                    userId: "user_id",
                    vehicleTypes: Optional([
                        VehicleTypeEnum.sedan
                    ]),
                    waiting: Optional(true)
                )
            )),
            executorDepartments: Optional([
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
                cancelledAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                completedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                coordinatorOrgId: Optional("coordinator_org_id"),
                coordinatorSetupNotes: Optional("coordinator_setup_notes"),
                createdByOrgId: "created_by_org_id",
                createdByUserId: Optional("created_by_user_id"),
                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                driverId: Optional("driver_id"),
                exceptionAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                executorOrgId: Optional("executor_org_id"),
                flightLegIds: Optional([
                    "flight_leg_ids"
                ]),
                flightSetupNotes: Optional("flight_setup_notes"),
                inProgressAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                messages: Optional([
                    TaskGroupMessage1(
                        message: "message",
                        orgId: "org_id",
                        timestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        userId: "user_id"
                    )
                ]),
                mileageEstimated: Optional(1.1),
                offChrtExecutorOrgDataId: Optional("off_chrt_executor_org_data_id"),
                offChrtShipperOrgDataId: Optional("off_chrt_shipper_org_data_id"),
                orderId: "order_id",
                orderOffChrtReferenceId: Optional("order_off_chrt_reference_id"),
                orderShortId: "1234-5678",
                schemaVersion: 1,
                shipperOrgId: Optional("shipper_org_id"),
                shortId: "123-456-789",
                skippedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                stagedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                status: Optional(TaskGroupStatusEnum1.draft),
                taskGroupS3ObjectMetadataIds: Optional([
                    "task_group_s3_object_metadata_ids"
                ]),
                taskGroupType: TaskGroupTypeEnum1.chrtGroundProvider,
                taskIds: Optional([
                    "task_ids"
                ]),
                vehicleType: Optional(VehicleTypeEnum.sedan),
                waitTimeTotalMinutes: Optional(1.1)
            ),
            tasksExpanded: Optional([
                TaskExpanded(
                    allowedActions: Optional([
                        TaskExpandedAllowedActionsItem.shippingActionEnum(
                            ShippingActionEnum.readOrderForShipper
                        )
                    ]),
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
                    contacts: Optional([
                        Contact1(
                            id: "_id",
                            createdByOrgId: "created_by_org_id",
                            name: "name",
                            schemaVersion: 1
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
        let response = try await client.shipping.taskGroups.expanded.forDriverV1(
            taskGroupId: "task_group_id",
            request: OrderAndTaskGroupExpandedReq(

            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func forProviderOperatorsV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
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
                    "archived_at_timestamp": "2024-01-15T09:30:00Z",
                    "auto_assign_enabled": true,
                    "available_according_to_driver": true,
                    "available_according_to_operators": true,
                    "email_address_primary": "email_address_primary",
                    "email_address_secondary": "email_address_secondary",
                    "first_name": "first_name",
                    "last_name": "last_name",
                    "last_seen_at_location": {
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
                      "id": 1,
                      "type": "Feature"
                    },
                    "last_seen_at_location_city": "last_seen_at_location_city",
                    "last_seen_at_location_large_city": "last_seen_at_location_large_city",
                    "last_seen_at_timestamp": "2024-01-15T09:30:00Z",
                    "org_id": "org_id",
                    "phone_number_primary": "phone_number_primary",
                    "phone_number_secondary": "phone_number_secondary",
                    "schema_version": 1,
                    "status": "unassigned",
                    "user_id": "user_id",
                    "vehicle_types": [
                      "sedan"
                    ],
                    "waiting": true
                  },
                  "executor_departments": [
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
                    "cancelled_at_timestamp": "2024-01-15T09:30:00Z",
                    "completed_at_timestamp": "2024-01-15T09:30:00Z",
                    "coordinator_org_id": "coordinator_org_id",
                    "coordinator_setup_notes": "coordinator_setup_notes",
                    "created_by_org_id": "created_by_org_id",
                    "created_by_user_id": "created_by_user_id",
                    "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                    "driver_id": "driver_id",
                    "exception_at_timestamp": "2024-01-15T09:30:00Z",
                    "executor_org_id": "executor_org_id",
                    "flight_leg_ids": [
                      "flight_leg_ids"
                    ],
                    "flight_setup_notes": "flight_setup_notes",
                    "in_progress_at_timestamp": "2024-01-15T09:30:00Z",
                    "messages": [
                      {
                        "message": "message",
                        "org_id": "org_id",
                        "timestamp": "2024-01-15T09:30:00Z",
                        "user_id": "user_id"
                      }
                    ],
                    "mileage_estimated": 1.1,
                    "off_chrt_executor_org_data_id": "off_chrt_executor_org_data_id",
                    "off_chrt_shipper_org_data_id": "off_chrt_shipper_org_data_id",
                    "order_id": "order_id",
                    "order_off_chrt_reference_id": "order_off_chrt_reference_id",
                    "order_short_id": "1234-5678",
                    "schema_version": 1,
                    "shipper_org_id": "shipper_org_id",
                    "short_id": "123-456-789",
                    "skipped_at_timestamp": "2024-01-15T09:30:00Z",
                    "staged_at_timestamp": "2024-01-15T09:30:00Z",
                    "status": "draft",
                    "task_group_s3_object_metadata_ids": [
                      "task_group_s3_object_metadata_ids"
                    ],
                    "task_group_type": "chrt_ground_provider",
                    "task_ids": [
                      "task_ids"
                    ],
                    "vehicle_type": "sedan",
                    "wait_time_total_minutes": 1.1
                  },
                  "tasks_expanded": [
                    {
                      "allowed_actions": [
                        "readOrderForShipper"
                      ],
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
                      "contacts": [
                        {
                          "_id": "_id",
                          "created_by_org_id": "created_by_org_id",
                          "name": "name",
                          "schema_version": 1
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
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TaskGroupExpanded(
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
                    archivedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    autoAssignEnabled: Optional(true),
                    availableAccordingToDriver: Optional(true),
                    availableAccordingToOperators: Optional(true),
                    emailAddressPrimary: Optional("email_address_primary"),
                    emailAddressSecondary: Optional("email_address_secondary"),
                    firstName: Optional("first_name"),
                    lastName: Optional("last_name"),
                    lastSeenAtLocation: Optional(LocationFeature(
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
                        id: Optional(Id.int(
                            1
                        )),
                        type: .feature
                    )),
                    lastSeenAtLocationCity: Optional("last_seen_at_location_city"),
                    lastSeenAtLocationLargeCity: Optional("last_seen_at_location_large_city"),
                    lastSeenAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    orgId: "org_id",
                    phoneNumberPrimary: Optional("phone_number_primary"),
                    phoneNumberSecondary: Optional("phone_number_secondary"),
                    schemaVersion: 1,
                    status: Optional(DriverStatusEnum.unassigned),
                    userId: "user_id",
                    vehicleTypes: Optional([
                        VehicleTypeEnum.sedan
                    ]),
                    waiting: Optional(true)
                )
            )),
            executorDepartments: Optional([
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
                cancelledAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                completedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                coordinatorOrgId: Optional("coordinator_org_id"),
                coordinatorSetupNotes: Optional("coordinator_setup_notes"),
                createdByOrgId: "created_by_org_id",
                createdByUserId: Optional("created_by_user_id"),
                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                driverId: Optional("driver_id"),
                exceptionAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                executorOrgId: Optional("executor_org_id"),
                flightLegIds: Optional([
                    "flight_leg_ids"
                ]),
                flightSetupNotes: Optional("flight_setup_notes"),
                inProgressAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                messages: Optional([
                    TaskGroupMessage1(
                        message: "message",
                        orgId: "org_id",
                        timestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        userId: "user_id"
                    )
                ]),
                mileageEstimated: Optional(1.1),
                offChrtExecutorOrgDataId: Optional("off_chrt_executor_org_data_id"),
                offChrtShipperOrgDataId: Optional("off_chrt_shipper_org_data_id"),
                orderId: "order_id",
                orderOffChrtReferenceId: Optional("order_off_chrt_reference_id"),
                orderShortId: "1234-5678",
                schemaVersion: 1,
                shipperOrgId: Optional("shipper_org_id"),
                shortId: "123-456-789",
                skippedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                stagedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                status: Optional(TaskGroupStatusEnum1.draft),
                taskGroupS3ObjectMetadataIds: Optional([
                    "task_group_s3_object_metadata_ids"
                ]),
                taskGroupType: TaskGroupTypeEnum1.chrtGroundProvider,
                taskIds: Optional([
                    "task_ids"
                ]),
                vehicleType: Optional(VehicleTypeEnum.sedan),
                waitTimeTotalMinutes: Optional(1.1)
            ),
            tasksExpanded: Optional([
                TaskExpanded(
                    allowedActions: Optional([
                        TaskExpandedAllowedActionsItem.shippingActionEnum(
                            ShippingActionEnum.readOrderForShipper
                        )
                    ]),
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
                    contacts: Optional([
                        Contact1(
                            id: "_id",
                            createdByOrgId: "created_by_org_id",
                            name: "name",
                            schemaVersion: 1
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
        let response = try await client.shipping.taskGroups.expanded.forProviderOperatorsV1(
            taskGroupId: "task_group_id",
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
                  "awb_numbers": [
                    "awb_numbers"
                  ],
                  "coordinator_org_company_name": "coordinator_org_company_name",
                  "coordinator_org_handle": "coordinator_org_handle",
                  "coordinator_org_id": "coordinator_org_id",
                  "driver": {
                    "_id": "_id",
                    "archived_at_timestamp": "2024-01-15T09:30:00Z",
                    "auto_assign_enabled": true,
                    "available_according_to_driver": true,
                    "available_according_to_operators": true,
                    "email_address_primary": "email_address_primary",
                    "email_address_secondary": "email_address_secondary",
                    "first_name": "first_name",
                    "last_name": "last_name",
                    "last_seen_at_location": {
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
                      "id": 1,
                      "type": "Feature"
                    },
                    "last_seen_at_location_city": "last_seen_at_location_city",
                    "last_seen_at_location_large_city": "last_seen_at_location_large_city",
                    "last_seen_at_timestamp": "2024-01-15T09:30:00Z",
                    "org_id": "org_id",
                    "phone_number_primary": "phone_number_primary",
                    "phone_number_secondary": "phone_number_secondary",
                    "schema_version": 1,
                    "status": "unassigned",
                    "user_id": "user_id",
                    "vehicle_types": [
                      "sedan"
                    ],
                    "waiting": true
                  },
                  "executor_departments": [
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
                    "cancelled_at_timestamp": "2024-01-15T09:30:00Z",
                    "completed_at_timestamp": "2024-01-15T09:30:00Z",
                    "coordinator_org_id": "coordinator_org_id",
                    "coordinator_setup_notes": "coordinator_setup_notes",
                    "created_by_org_id": "created_by_org_id",
                    "created_by_user_id": "created_by_user_id",
                    "draft_started_at_timestamp": "2024-01-15T09:30:00Z",
                    "driver_id": "driver_id",
                    "exception_at_timestamp": "2024-01-15T09:30:00Z",
                    "executor_org_id": "executor_org_id",
                    "flight_leg_ids": [
                      "flight_leg_ids"
                    ],
                    "flight_setup_notes": "flight_setup_notes",
                    "in_progress_at_timestamp": "2024-01-15T09:30:00Z",
                    "messages": [
                      {
                        "message": "message",
                        "org_id": "org_id",
                        "timestamp": "2024-01-15T09:30:00Z",
                        "user_id": "user_id"
                      }
                    ],
                    "mileage_estimated": 1.1,
                    "off_chrt_executor_org_data_id": "off_chrt_executor_org_data_id",
                    "off_chrt_shipper_org_data_id": "off_chrt_shipper_org_data_id",
                    "order_id": "order_id",
                    "order_off_chrt_reference_id": "order_off_chrt_reference_id",
                    "order_short_id": "1234-5678",
                    "schema_version": 1,
                    "shipper_org_id": "shipper_org_id",
                    "short_id": "123-456-789",
                    "skipped_at_timestamp": "2024-01-15T09:30:00Z",
                    "staged_at_timestamp": "2024-01-15T09:30:00Z",
                    "status": "draft",
                    "task_group_s3_object_metadata_ids": [
                      "task_group_s3_object_metadata_ids"
                    ],
                    "task_group_type": "chrt_ground_provider",
                    "task_ids": [
                      "task_ids"
                    ],
                    "vehicle_type": "sedan",
                    "wait_time_total_minutes": 1.1
                  },
                  "tasks_expanded": [
                    {
                      "allowed_actions": [
                        "readOrderForShipper"
                      ],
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
                      "contacts": [
                        {
                          "_id": "_id",
                          "created_by_org_id": "created_by_org_id",
                          "name": "name",
                          "schema_version": 1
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
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TaskGroupExpanded(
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
                    archivedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    autoAssignEnabled: Optional(true),
                    availableAccordingToDriver: Optional(true),
                    availableAccordingToOperators: Optional(true),
                    emailAddressPrimary: Optional("email_address_primary"),
                    emailAddressSecondary: Optional("email_address_secondary"),
                    firstName: Optional("first_name"),
                    lastName: Optional("last_name"),
                    lastSeenAtLocation: Optional(LocationFeature(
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
                        id: Optional(Id.int(
                            1
                        )),
                        type: .feature
                    )),
                    lastSeenAtLocationCity: Optional("last_seen_at_location_city"),
                    lastSeenAtLocationLargeCity: Optional("last_seen_at_location_large_city"),
                    lastSeenAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    orgId: "org_id",
                    phoneNumberPrimary: Optional("phone_number_primary"),
                    phoneNumberSecondary: Optional("phone_number_secondary"),
                    schemaVersion: 1,
                    status: Optional(DriverStatusEnum.unassigned),
                    userId: "user_id",
                    vehicleTypes: Optional([
                        VehicleTypeEnum.sedan
                    ]),
                    waiting: Optional(true)
                )
            )),
            executorDepartments: Optional([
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
                cancelledAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                completedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                coordinatorOrgId: Optional("coordinator_org_id"),
                coordinatorSetupNotes: Optional("coordinator_setup_notes"),
                createdByOrgId: "created_by_org_id",
                createdByUserId: Optional("created_by_user_id"),
                draftStartedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                driverId: Optional("driver_id"),
                exceptionAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                executorOrgId: Optional("executor_org_id"),
                flightLegIds: Optional([
                    "flight_leg_ids"
                ]),
                flightSetupNotes: Optional("flight_setup_notes"),
                inProgressAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                messages: Optional([
                    TaskGroupMessage1(
                        message: "message",
                        orgId: "org_id",
                        timestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        userId: "user_id"
                    )
                ]),
                mileageEstimated: Optional(1.1),
                offChrtExecutorOrgDataId: Optional("off_chrt_executor_org_data_id"),
                offChrtShipperOrgDataId: Optional("off_chrt_shipper_org_data_id"),
                orderId: "order_id",
                orderOffChrtReferenceId: Optional("order_off_chrt_reference_id"),
                orderShortId: "1234-5678",
                schemaVersion: 1,
                shipperOrgId: Optional("shipper_org_id"),
                shortId: "123-456-789",
                skippedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                stagedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                status: Optional(TaskGroupStatusEnum1.draft),
                taskGroupS3ObjectMetadataIds: Optional([
                    "task_group_s3_object_metadata_ids"
                ]),
                taskGroupType: TaskGroupTypeEnum1.chrtGroundProvider,
                taskIds: Optional([
                    "task_ids"
                ]),
                vehicleType: Optional(VehicleTypeEnum.sedan),
                waitTimeTotalMinutes: Optional(1.1)
            ),
            tasksExpanded: Optional([
                TaskExpanded(
                    allowedActions: Optional([
                        TaskExpandedAllowedActionsItem.shippingActionEnum(
                            ShippingActionEnum.readOrderForShipper
                        )
                    ]),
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
                    contacts: Optional([
                        Contact1(
                            id: "_id",
                            createdByOrgId: "created_by_org_id",
                            name: "name",
                            schemaVersion: 1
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
        let response = try await client.shipping.taskGroups.expanded.forShipperOperatorsV1(
            taskGroupId: "task_group_id",
            request: OrderAndTaskGroupExpandedReq(

            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listForDriverV11() async throws -> Void {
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
        let expectedResponse = TaskGroupExpandedListRes(
            items: [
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
            ],
            totalCount: 1
        )
        let response = try await client.shipping.taskGroups.expanded.listForDriverV1(
            sortBy: .draftStartedAtTimestamp,
            sortOrder: .asc,
            page: 1,
            pageSize: 1,
            search: "search",
            filterTaskGroupIds: [
                "filter_task_group_ids"
            ],
            filterStatus: [
                .draft
            ],
            filterDraftStartedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterDraftStartedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterStagedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterStagedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterInProgressAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterInProgressAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCompletedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCompletedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterSkippedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterSkippedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCancelledAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCancelledAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterExceptionAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterExceptionAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCoordinatorOrgId: "filter_coordinator_org_id",
            filterShipperOrgId: "filter_shipper_org_id",
            filterOffChrtShipperOrgDataId: "filter_off_chrt_shipper_org_data_id",
            request: OrderAndTaskGroupExpandedReq(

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
        let expectedResponse = TaskGroupExpandedListRes(
            items: [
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
            ],
            totalCount: 1
        )
        let response = try await client.shipping.taskGroups.expanded.listForProviderOperatorsV1(
            providerRole: .all,
            sortBy: .draftStartedAtTimestamp,
            sortOrder: .asc,
            page: 1,
            pageSize: 1,
            search: "search",
            filterTaskGroupIds: [
                "filter_task_group_ids"
            ],
            filterOrderIds: [
                "filter_order_ids"
            ],
            filterStatus: [
                .draft
            ],
            filterTaskGroupType: [
                .chrtGroundProvider
            ],
            filterVehicleType: [
                .sedan
            ],
            filterDraftStartedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterDraftStartedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterStagedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterStagedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterInProgressAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterInProgressAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCompletedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCompletedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterSkippedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterSkippedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCancelledAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCancelledAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterExceptionAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterExceptionAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterDriverId: "filter_driver_id",
            filterCoordinatorOrgId: "filter_coordinator_org_id",
            filterShipperOrgId: "filter_shipper_org_id",
            filterOffChrtShipperOrgDataId: "filter_off_chrt_shipper_org_data_id",
            request: OrderAndTaskGroupExpandedReq(

            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}