import Foundation
import Testing
import Chrt

@Suite("MembersClient Wire Tests") struct MembersClientWireTests {
    @Test func createAdminInvitationV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "accepted_at": "2024-01-15T09:30:00Z",
                  "accepted_user_id": "accepted_user_id",
                  "created_at": "2024-01-15T09:30:00Z",
                  "email": "email",
                  "expires_at": "2024-01-15T09:30:00Z",
                  "id": "id",
                  "inviter_user_id": "inviter_user_id",
                  "organization_id": "organization_id",
                  "revoked_at": "2024-01-15T09:30:00Z",
                  "role_slug": "role_slug",
                  "state": "state",
                  "updated_at": "2024-01-15T09:30:00Z"
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = WorkOsInvitation(
            acceptedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            acceptedUserId: Optional("accepted_user_id"),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            email: "email",
            expiresAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            id: "id",
            inviterUserId: Optional("inviter_user_id"),
            organizationId: Optional("organization_id"),
            revokedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            roleSlug: Optional("role_slug"),
            state: "state",
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.orgs.members.createAdminInvitationV1(
            request: OrgMemberInvitationCreateReq(
                emailAddress: "email_address"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createDriverInvitationV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "accepted_at": "2024-01-15T09:30:00Z",
                  "accepted_user_id": "accepted_user_id",
                  "created_at": "2024-01-15T09:30:00Z",
                  "email": "email",
                  "expires_at": "2024-01-15T09:30:00Z",
                  "id": "id",
                  "inviter_user_id": "inviter_user_id",
                  "organization_id": "organization_id",
                  "revoked_at": "2024-01-15T09:30:00Z",
                  "role_slug": "role_slug",
                  "state": "state",
                  "updated_at": "2024-01-15T09:30:00Z"
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = WorkOsInvitation(
            acceptedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            acceptedUserId: Optional("accepted_user_id"),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            email: "email",
            expiresAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            id: "id",
            inviterUserId: Optional("inviter_user_id"),
            organizationId: Optional("organization_id"),
            revokedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            roleSlug: Optional("role_slug"),
            state: "state",
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.orgs.members.createDriverInvitationV1(
            request: OrgMemberInvitationCreateReq(
                emailAddress: "email_address"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createMemberInvitationV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "accepted_at": "2024-01-15T09:30:00Z",
                  "accepted_user_id": "accepted_user_id",
                  "created_at": "2024-01-15T09:30:00Z",
                  "email": "email",
                  "expires_at": "2024-01-15T09:30:00Z",
                  "id": "id",
                  "inviter_user_id": "inviter_user_id",
                  "organization_id": "organization_id",
                  "revoked_at": "2024-01-15T09:30:00Z",
                  "role_slug": "role_slug",
                  "state": "state",
                  "updated_at": "2024-01-15T09:30:00Z"
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = WorkOsInvitation(
            acceptedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            acceptedUserId: Optional("accepted_user_id"),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            email: "email",
            expiresAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            id: "id",
            inviterUserId: Optional("inviter_user_id"),
            organizationId: Optional("organization_id"),
            revokedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            roleSlug: Optional("role_slug"),
            state: "state",
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.orgs.members.createMemberInvitationV1(
            request: OrgMemberInvitationCreateReq(
                emailAddress: "email_address"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listInvitationsV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "items": [
                    {
                      "accepted_at": "2024-01-15T09:30:00Z",
                      "accepted_user_id": "accepted_user_id",
                      "created_at": "2024-01-15T09:30:00Z",
                      "email": "email",
                      "expires_at": "2024-01-15T09:30:00Z",
                      "id": "id",
                      "inviter_user_id": "inviter_user_id",
                      "organization_id": "organization_id",
                      "revoked_at": "2024-01-15T09:30:00Z",
                      "role_slug": "role_slug",
                      "state": "state",
                      "updated_at": "2024-01-15T09:30:00Z"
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
        let expectedResponse = OrgInvitationListRes(
            items: [
                WorkOsInvitation(
                    acceptedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    acceptedUserId: Optional("accepted_user_id"),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    email: "email",
                    expiresAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    id: "id",
                    inviterUserId: Optional("inviter_user_id"),
                    organizationId: Optional("organization_id"),
                    revokedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    roleSlug: Optional("role_slug"),
                    state: "state",
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )
            ],
            totalCount: 1
        )
        let response = try await client.orgs.members.listInvitationsV1(
            includeNonPending: true,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func resendInvitationV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "accepted_at": "2024-01-15T09:30:00Z",
                  "accepted_user_id": "accepted_user_id",
                  "created_at": "2024-01-15T09:30:00Z",
                  "email": "email",
                  "expires_at": "2024-01-15T09:30:00Z",
                  "id": "id",
                  "inviter_user_id": "inviter_user_id",
                  "organization_id": "organization_id",
                  "revoked_at": "2024-01-15T09:30:00Z",
                  "role_slug": "role_slug",
                  "state": "state",
                  "updated_at": "2024-01-15T09:30:00Z"
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = WorkOsInvitation(
            acceptedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            acceptedUserId: Optional("accepted_user_id"),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            email: "email",
            expiresAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            id: "id",
            inviterUserId: Optional("inviter_user_id"),
            organizationId: Optional("organization_id"),
            revokedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            roleSlug: Optional("role_slug"),
            state: "state",
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.orgs.members.resendInvitationV1(
            invitationId: "invitation_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func revokeInvitationV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "accepted_at": "2024-01-15T09:30:00Z",
                  "accepted_user_id": "accepted_user_id",
                  "created_at": "2024-01-15T09:30:00Z",
                  "email": "email",
                  "expires_at": "2024-01-15T09:30:00Z",
                  "id": "id",
                  "inviter_user_id": "inviter_user_id",
                  "organization_id": "organization_id",
                  "revoked_at": "2024-01-15T09:30:00Z",
                  "role_slug": "role_slug",
                  "state": "state",
                  "updated_at": "2024-01-15T09:30:00Z"
                }
                """#.utf8
            )
        )
        let client = ChrtClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = WorkOsInvitation(
            acceptedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            acceptedUserId: Optional("accepted_user_id"),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            email: "email",
            expiresAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            id: "id",
            inviterUserId: Optional("inviter_user_id"),
            organizationId: Optional("organization_id"),
            revokedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            roleSlug: Optional("role_slug"),
            state: "state",
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.orgs.members.revokeInvitationV1(
            invitationId: "invitation_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func removeMemberV11() async throws -> Void {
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
        let response = try await client.orgs.members.removeMemberV1(
            userId: "user_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateMemberRoleV11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "created_at": "2024-01-15T09:30:00Z",
                  "id": "id",
                  "organization_id": "organization_id",
                  "role": {
                    "slug": "slug"
                  },
                  "status": "status",
                  "updated_at": "2024-01-15T09:30:00Z",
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
        let expectedResponse = WorkOsOrganizationMembership(
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            id: "id",
            organizationId: "organization_id",
            role: WorkOsMembershipRole(
                slug: "slug"
            ),
            status: "status",
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            userId: "user_id"
        )
        let response = try await client.orgs.members.updateMemberRoleV1(
            userId: "user_id",
            request: .init(role: .admin),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}