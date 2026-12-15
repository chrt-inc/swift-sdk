import Foundation
import Testing
import Chrt

@Suite("OrgBiddingGroupsClient Wire Tests") struct OrgBiddingGroupsClientWireTests {
    @Test func addOffChrtProviderMemberV11() async throws -> Void {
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
        let response = try await client.listing.orgBiddingGroups.addOffChrtProviderMemberV1(
            groupId: "group_id",
            offChrtOrgDataId: "off_chrt_org_data_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func addProviderMemberV11() async throws -> Void {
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
        let response = try await client.listing.orgBiddingGroups.addProviderMemberV1(
            groupId: "group_id",
            providerOrgId: "provider_org_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func byIdV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "_id": "_id",
                  "created_at_timestamp": "2024-01-15T09:30:00Z",
                  "created_by_user_id": "created_by_user_id",
                  "group_name": "group_name",
                  "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                  "off_chrt_provider_org_data_ids": [
                    "off_chrt_provider_org_data_ids"
                  ],
                  "owner_org_id": "owner_org_id",
                  "provider_org_ids": [
                    "provider_org_ids"
                  ],
                  "schema_version": 1
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = OrgBiddingGroup1(
            id: "_id",
            createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            createdByUserId: "created_by_user_id",
            groupName: "group_name",
            lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            offChrtProviderOrgDataIds: Optional([
                "off_chrt_provider_org_data_ids"
            ]),
            ownerOrgId: "owner_org_id",
            providerOrgIds: Optional([
                "provider_org_ids"
            ]),
            schemaVersion: 1
        )
        let response = try await client.listing.orgBiddingGroups.byIdV1(
            groupId: "group_id",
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
        let response = try await client.listing.orgBiddingGroups.createV1(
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
        let response = try await client.listing.orgBiddingGroups.deleteV1(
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
                      "created_by_user_id": "created_by_user_id",
                      "group_name": "group_name",
                      "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                      "off_chrt_provider_org_data_ids": [
                        "off_chrt_provider_org_data_ids"
                      ],
                      "off_chrt_providers": [
                        {
                          "_id": "_id",
                          "created_by_user_id": "created_by_user_id",
                          "name": "name",
                          "org_type": "provider",
                          "owned_by_org_id": "owned_by_org_id",
                          "schema_version": 1
                        }
                      ],
                      "owner_org_id": "owner_org_id",
                      "provider_org_ids": [
                        "provider_org_ids"
                      ],
                      "providers": [
                        {
                          "_id": "_id",
                          "name": "name",
                          "org_id": "org_id",
                          "org_type": "provider",
                          "schema_version": 1
                        }
                      ],
                      "schema_version": 1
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
        let expectedResponse = OrgBiddingGroupListRes(
            items: [
                OrgBiddingGroupListItemRes(
                    id: "_id",
                    createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    createdByUserId: "created_by_user_id",
                    groupName: "group_name",
                    lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    offChrtProviderOrgDataIds: Optional([
                        "off_chrt_provider_org_data_ids"
                    ]),
                    offChrtProviders: Optional([
                        OffChrtOrgData1(
                            id: "_id",
                            createdByUserId: "created_by_user_id",
                            name: "name",
                            orgType: OrgTypeEnum.provider,
                            ownedByOrgId: "owned_by_org_id",
                            schemaVersion: 1
                        )
                    ]),
                    ownerOrgId: "owner_org_id",
                    providerOrgIds: Optional([
                        "provider_org_ids"
                    ]),
                    providers: Optional([
                        OrgPublicData1(
                            id: "_id",
                            name: "name",
                            orgId: "org_id",
                            orgType: OrgTypeEnum.provider,
                            schemaVersion: 1
                        )
                    ]),
                    schemaVersion: 1
                )
            ],
            totalCount: 1
        )
        let response = try await client.listing.orgBiddingGroups.listByOrgV1(
            sortBy: .createdAtTimestamp,
            sortOrder: .asc,
            page: 1,
            pageSize: 1,
            filterCreatedByUserId: "filter_created_by_user_id",
            filterProviderOrgId: "filter_provider_org_id",
            filterCreatedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterCreatedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterLastEditedAtTimestampGte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            filterLastEditedAtTimestampLte: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func removeOffChrtProviderMemberV11() async throws -> Void {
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
        let response = try await client.listing.orgBiddingGroups.removeOffChrtProviderMemberV1(
            groupId: "group_id",
            offChrtOrgDataId: "off_chrt_org_data_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func removeProviderMemberV11() async throws -> Void {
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
        let response = try await client.listing.orgBiddingGroups.removeProviderMemberV1(
            groupId: "group_id",
            providerOrgId: "provider_org_id",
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
        let response = try await client.listing.orgBiddingGroups.updateNameV1(
            groupId: "group_id",
            groupName: "group_name",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}