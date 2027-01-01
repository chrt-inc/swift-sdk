import Foundation

public final class MembersClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Sends a WorkOS organization invitation with the admin WorkOS role. Returns 429 if an invitation email went to this address in the last minute or 10 times in the last day. | authz: cedar=inviteAdmin | (OrgMemberInvitationCreateReq) -> (WorkOSInvitation)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.members.createAdminInvitationV1(request: OrgMemberInvitationCreateReq(
    ///         emailAddress: "email_address"
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createAdminInvitationV1(request: OrgMemberInvitationCreateReq, requestOptions: RequestOptions? = nil) async throws -> WorkOsInvitation {
        return try await httpClient.performRequest(
            method: .post,
            path: "/orgs/members/invitations/create/admin/v1",
            body: request,
            requestOptions: requestOptions,
            responseType: WorkOsInvitation.self
        )
    }

    /// Sends a WorkOS organization invitation with the driver WorkOS role. Provider organizations only. Returns 429 if an invitation email went to this address in the last minute or 10 times in the last day. | authz: cedar=inviteDriver | (OrgMemberInvitationCreateReq) -> (WorkOSInvitation)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.members.createDriverInvitationV1(request: OrgMemberInvitationCreateReq(
    ///         emailAddress: "email_address"
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createDriverInvitationV1(request: OrgMemberInvitationCreateReq, requestOptions: RequestOptions? = nil) async throws -> WorkOsInvitation {
        return try await httpClient.performRequest(
            method: .post,
            path: "/orgs/members/invitations/create/driver/v1",
            body: request,
            requestOptions: requestOptions,
            responseType: WorkOsInvitation.self
        )
    }

    /// Sends a WorkOS organization invitation with the member WorkOS role. Returns 429 if an invitation email went to this address in the last minute or 10 times in the last day. | authz: cedar=inviteMember | (OrgMemberInvitationCreateReq) -> (WorkOSInvitation)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.members.createMemberInvitationV1(request: OrgMemberInvitationCreateReq(
    ///         emailAddress: "email_address"
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createMemberInvitationV1(request: OrgMemberInvitationCreateReq, requestOptions: RequestOptions? = nil) async throws -> WorkOsInvitation {
        return try await httpClient.performRequest(
            method: .post,
            path: "/orgs/members/invitations/create/member/v1",
            body: request,
            requestOptions: requestOptions,
            responseType: WorkOsInvitation.self
        )
    }

    /// Lists organization invitations for the caller's organization, pending only by default. | authz: cedar=listInvitations | () -> (OrgInvitationListRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.members.listInvitationsV1(includeNonPending: true)
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter includeNonPending: When true, includes accepted, expired, and revoked invitations
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listInvitationsV1(includeNonPending: Bool? = nil, requestOptions: RequestOptions? = nil) async throws -> OrgInvitationListRes {
        return try await httpClient.performRequest(
            method: .get,
            path: "/orgs/members/invitations/list/v1",
            queryParams: [
                "include_non_pending": includeNonPending.map { .bool($0) }
            ],
            requestOptions: requestOptions,
            responseType: OrgInvitationListRes.self
        )
    }

    /// Resends a pending member or driver WorkOS invitation belonging to the caller's organization; an admin or legacy-role invitation must be revoked and replaced with a new invitation. Returns 429 if an invitation email went to this address in the last minute or 10 times in the last day. | authz: cedar=resendInvitation | () -> (WorkOSInvitation)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.members.resendInvitationV1(invitationId: "invitation_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func resendInvitationV1(invitationId: String, requestOptions: RequestOptions? = nil) async throws -> WorkOsInvitation {
        return try await httpClient.performRequest(
            method: .post,
            path: "/orgs/members/invitations/resend/v1/\(invitationId)",
            requestOptions: requestOptions,
            responseType: WorkOsInvitation.self
        )
    }

    /// Revokes a pending WorkOS invitation belonging to the caller's organization. | authz: cedar=revokeInvitation | () -> (WorkOSInvitation)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.members.revokeInvitationV1(invitationId: "invitation_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func revokeInvitationV1(invitationId: String, requestOptions: RequestOptions? = nil) async throws -> WorkOsInvitation {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/orgs/members/invitations/revoke/v1/\(invitationId)",
            requestOptions: requestOptions,
            responseType: WorkOsInvitation.self
        )
    }

    /// Deactivates a member's WorkOS membership, deletes their authz record, archives any driver profile, and removes them from departments, notification groups, order templates, and open orders. Remove a superUser's superUser role first. | authz: cedar=removeMember | () -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.members.removeMemberV1(userId: "user_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter userId: Must be a string starting with `user_`
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func removeMemberV1(userId: String, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/orgs/members/remove/v1/\(userId)",
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Updates a member's WorkOS organization role without changing their CHRT roles. The driver role is for provider organizations only. | authz: cedar=updateMemberRole | (OrgMemberRoleUpdateReq) -> (WorkOSOrganizationMembership)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.members.updateMemberRoleV1(
    ///         userId: "user_id",
    ///         request: .init(role: .admin)
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter userId: Must be a string starting with `user_`
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func updateMemberRoleV1(userId: String, request: Requests.OrgMemberRoleUpdateReq, requestOptions: RequestOptions? = nil) async throws -> WorkOsOrganizationMembership {
        return try await httpClient.performRequest(
            method: .put,
            path: "/orgs/members/update_role/v1/\(userId)",
            body: request,
            requestOptions: requestOptions,
            responseType: WorkOsOrganizationMembership.self
        )
    }
}