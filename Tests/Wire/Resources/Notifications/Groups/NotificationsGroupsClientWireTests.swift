import Foundation
import Testing
import Chrt

@Suite("NotificationsGroupsClient Wire Tests") struct NotificationsGroupsClientWireTests {
    @Test func addEventV11() async throws -> Void {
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
        let response = try await client.notifications.groups.addEventV1(
            groupId: "group_id",
            channel: "email",
            event: "shipping.order.staged",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func addUserV11() async throws -> Void {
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
        let response = try await client.notifications.groups.addUserV1(
            groupId: "group_id",
            userId: "user_id",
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
        let response = try await client.notifications.groups.createV1(
            request: .init(
                groupName: "group_name",
                schemaVersion: 1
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
        let response = try await client.notifications.groups.deleteV1(
            groupId: "group_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getForAdministratorV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "allowed_actions": [
                    "readOrderForShipper"
                  ],
                  "notification_group": {
                    "_id": "_id",
                    "created_at_timestamp": "2024-01-15T09:30:00Z",
                    "email_events": [
                      "shipping.order.staged"
                    ],
                    "group_name": "group_name",
                    "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                    "org_id": "org_id",
                    "push_events": [
                      "shipping.order.staged"
                    ],
                    "schema_version": 1,
                    "sms_events": [
                      "shipping.order.staged"
                    ],
                    "user_ids": [
                      "user_ids"
                    ],
                    "user_ids_opted_out": [
                      "user_ids_opted_out"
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
        let expectedResponse = NotificationGroupExpandedRes(
            allowedActions: [
                NotificationGroupExpandedResAllowedActionsItem.shippingActionEnum(
                    ShippingActionEnum.readOrderForShipper
                )
            ],
            notificationGroup: NotificationGroup1(
                id: "_id",
                createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                emailEvents: Optional([
                    NotificationEventsForOrgsEnum.shippingOrderStaged
                ]),
                groupName: "group_name",
                lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                orgId: "org_id",
                pushEvents: Optional([
                    NotificationEventsForOrgsEnum.shippingOrderStaged
                ]),
                schemaVersion: 1,
                smsEvents: Optional([
                    NotificationEventsForOrgsEnum.shippingOrderStaged
                ]),
                userIds: Optional([
                    "user_ids"
                ]),
                userIdsOptedOut: Optional([
                    "user_ids_opted_out"
                ])
            )
        )
        let response = try await client.notifications.groups.getForAdministratorV1(
            groupId: "group_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getForMemberV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "_id": "_id",
                  "email_events": [
                    "shipping.order.staged"
                  ],
                  "group_name": "group_name",
                  "is_opted_out": true,
                  "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                  "org_id": "org_id",
                  "push_events": [
                    "shipping.order.staged"
                  ],
                  "schema_version": 1,
                  "sms_events": [
                    "shipping.order.staged"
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
        let expectedResponse = NotificationGroupLimitedForDriver1(
            id: "_id",
            emailEvents: [
                NotificationEventsForOrgsEnum.shippingOrderStaged
            ],
            groupName: "group_name",
            isOptedOut: true,
            lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            orgId: "org_id",
            pushEvents: [
                NotificationEventsForOrgsEnum.shippingOrderStaged
            ],
            schemaVersion: 1,
            smsEvents: [
                NotificationEventsForOrgsEnum.shippingOrderStaged
            ]
        )
        let response = try await client.notifications.groups.getForMemberV1(
            groupId: "group_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listByOrgV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "items": [
                    {
                      "_id": "_id",
                      "created_at_timestamp": "2024-01-15T09:30:00Z",
                      "email_events": [
                        "shipping.order.staged"
                      ],
                      "group_name": "group_name",
                      "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                      "org_id": "org_id",
                      "push_events": [
                        "shipping.order.staged"
                      ],
                      "schema_version": 1,
                      "sms_events": [
                        "shipping.order.staged"
                      ],
                      "user_ids": [
                        "user_ids"
                      ],
                      "user_ids_opted_out": [
                        "user_ids_opted_out"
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
        let expectedResponse = NotificationGroupListRes(
            items: [
                NotificationGroup1(
                    id: "_id",
                    createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    emailEvents: Optional([
                        NotificationEventsForOrgsEnum.shippingOrderStaged
                    ]),
                    groupName: "group_name",
                    lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    orgId: "org_id",
                    pushEvents: Optional([
                        NotificationEventsForOrgsEnum.shippingOrderStaged
                    ]),
                    schemaVersion: 1,
                    smsEvents: Optional([
                        NotificationEventsForOrgsEnum.shippingOrderStaged
                    ]),
                    userIds: Optional([
                        "user_ids"
                    ]),
                    userIdsOptedOut: Optional([
                        "user_ids_opted_out"
                    ])
                )
            ],
            totalCount: 1
        )
        let response = try await client.notifications.groups.listByOrgV1(
            page: 1,
            pageSize: 1,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listByUserV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "items": [
                    {
                      "_id": "_id",
                      "email_events": [
                        "shipping.order.staged"
                      ],
                      "group_name": "group_name",
                      "is_opted_out": true,
                      "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                      "org_id": "org_id",
                      "push_events": [
                        "shipping.order.staged"
                      ],
                      "schema_version": 1,
                      "sms_events": [
                        "shipping.order.staged"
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
        let expectedResponse = NotificationGroupUserListRes(
            items: [
                NotificationGroupLimitedForDriver1(
                    id: "_id",
                    emailEvents: [
                        NotificationEventsForOrgsEnum.shippingOrderStaged
                    ],
                    groupName: "group_name",
                    isOptedOut: true,
                    lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    orgId: "org_id",
                    pushEvents: [
                        NotificationEventsForOrgsEnum.shippingOrderStaged
                    ],
                    schemaVersion: 1,
                    smsEvents: [
                        NotificationEventsForOrgsEnum.shippingOrderStaged
                    ]
                )
            ],
            totalCount: 1
        )
        let response = try await client.notifications.groups.listByUserV1(
            page: 1,
            pageSize: 1,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func removeEventV11() async throws -> Void {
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
        let response = try await client.notifications.groups.removeEventV1(
            groupId: "group_id",
            channel: "email",
            event: "shipping.order.staged",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func removeUserV11() async throws -> Void {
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
        let response = try await client.notifications.groups.removeUserV1(
            groupId: "group_id",
            userId: "user_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateNameV11() async throws -> Void {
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
        let response = try await client.notifications.groups.updateNameV1(
            groupId: "group_id",
            groupName: "group_name",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func userOptInV11() async throws -> Void {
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
        let response = try await client.notifications.groups.userOptInV1(
            groupId: "group_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func userOptOutV11() async throws -> Void {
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
        let response = try await client.notifications.groups.userOptOutV1(
            groupId: "group_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}