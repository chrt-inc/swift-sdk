import Foundation
import Testing
import Chrt

@Suite("ServiceAccountsClient Wire Tests") struct ServiceAccountsClientWireTests {
    @Test func createApiKeyV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "api_key_id": "api_key_id",
                  "expires_at_timestamp": "2024-01-15T09:30:00Z",
                  "name": "name",
                  "obfuscated_value": "obfuscated_value",
                  "value": "value"
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AuthzServiceAccountApiKeyCreateRes(
            apiKeyId: "api_key_id",
            expiresAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            name: "name",
            obfuscatedValue: "obfuscated_value",
            value: "value"
        )
        let response = try await client.authz.serviceAccounts.createApiKeyV1(
            userId: "user_id",
            request: .init(name: "name"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listUnlinkedApiKeysV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                [
                  {
                    "api_key_id": "api_key_id",
                    "created_at_timestamp": "2024-01-15T09:30:00Z",
                    "expires_at_timestamp": "2024-01-15T09:30:00Z",
                    "last_used_at_timestamp": "2024-01-15T09:30:00Z",
                    "name": "name",
                    "obfuscated_value": "obfuscated_value"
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
            AuthzUnlinkedApiKeyRes(
                apiKeyId: "api_key_id",
                createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                expiresAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                lastUsedAtTimestamp: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                name: "name",
                obfuscatedValue: "obfuscated_value"
            )
        ]
        let response = try await client.authz.serviceAccounts.listUnlinkedApiKeysV1(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func linkApiKeyV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "_id": "_id",
                  "api_key_ids": [
                    "api_key_ids"
                  ],
                  "chrt_managed_roles": [
                    "driver"
                  ],
                  "created_at_timestamp": "2024-01-15T09:30:00Z",
                  "created_by_user_id": "created_by_user_id",
                  "custom_role_ids": [
                    "custom_role_ids"
                  ],
                  "display_name": "display_name",
                  "email_address": "email_address",
                  "group_ids": [
                    "group_ids"
                  ],
                  "kind": "human",
                  "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                  "org_id": "org_id",
                  "schema_version": 1,
                  "user_id": "user_id"
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = User1(
            id: "_id",
            apiKeyIds: Optional([
                "api_key_ids"
            ]),
            chrtManagedRoles: Optional([
                ChrtManagedRoleEnum1.driver
            ]),
            createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            createdByUserId: Optional("created_by_user_id"),
            customRoleIds: Optional([
                "custom_role_ids"
            ]),
            displayName: "display_name",
            emailAddress: Optional("email_address"),
            groupIds: Optional([
                "group_ids"
            ]),
            kind: UserKindEnum1.human,
            lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            orgId: "org_id",
            schemaVersion: 1,
            userId: "user_id"
        )
        let response = try await client.authz.serviceAccounts.linkApiKeyV1(
            userId: "user_id",
            apiKeyId: "api_key_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func revokeApiKeyV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "_id": "_id",
                  "api_key_ids": [
                    "api_key_ids"
                  ],
                  "chrt_managed_roles": [
                    "driver"
                  ],
                  "created_at_timestamp": "2024-01-15T09:30:00Z",
                  "created_by_user_id": "created_by_user_id",
                  "custom_role_ids": [
                    "custom_role_ids"
                  ],
                  "display_name": "display_name",
                  "email_address": "email_address",
                  "group_ids": [
                    "group_ids"
                  ],
                  "kind": "human",
                  "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                  "org_id": "org_id",
                  "schema_version": 1,
                  "user_id": "user_id"
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = User1(
            id: "_id",
            apiKeyIds: Optional([
                "api_key_ids"
            ]),
            chrtManagedRoles: Optional([
                ChrtManagedRoleEnum1.driver
            ]),
            createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            createdByUserId: Optional("created_by_user_id"),
            customRoleIds: Optional([
                "custom_role_ids"
            ]),
            displayName: "display_name",
            emailAddress: Optional("email_address"),
            groupIds: Optional([
                "group_ids"
            ]),
            kind: UserKindEnum1.human,
            lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            orgId: "org_id",
            schemaVersion: 1,
            userId: "user_id"
        )
        let response = try await client.authz.serviceAccounts.revokeApiKeyV1(
            userId: "user_id",
            apiKeyId: "api_key_id",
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
                  "api_key_ids": [
                    "api_key_ids"
                  ],
                  "chrt_managed_roles": [
                    "driver"
                  ],
                  "created_at_timestamp": "2024-01-15T09:30:00Z",
                  "created_by_user_id": "created_by_user_id",
                  "custom_role_ids": [
                    "custom_role_ids"
                  ],
                  "display_name": "display_name",
                  "email_address": "email_address",
                  "group_ids": [
                    "group_ids"
                  ],
                  "kind": "human",
                  "last_edited_at_timestamp": "2024-01-15T09:30:00Z",
                  "org_id": "org_id",
                  "schema_version": 1,
                  "user_id": "user_id"
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = User1(
            id: "_id",
            apiKeyIds: Optional([
                "api_key_ids"
            ]),
            chrtManagedRoles: Optional([
                ChrtManagedRoleEnum1.driver
            ]),
            createdAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            createdByUserId: Optional("created_by_user_id"),
            customRoleIds: Optional([
                "custom_role_ids"
            ]),
            displayName: "display_name",
            emailAddress: Optional("email_address"),
            groupIds: Optional([
                "group_ids"
            ]),
            kind: UserKindEnum1.human,
            lastEditedAtTimestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            orgId: "org_id",
            schemaVersion: 1,
            userId: "user_id"
        )
        let response = try await client.authz.serviceAccounts.createV1(
            request: .init(displayName: "display_name"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}