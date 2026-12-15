import Foundation

public final class OrgsClient: Sendable {
    public let accounts: AccountsClient
    public let airWaybillStockNumbers: AirWaybillStockNumbersClient
    public let airlineCargoAccounts: AirlineCargoAccountsClient
    public let complianceDocuments: ComplianceDocumentsClient
    public let connections: ConnectionsClient
    public let contacts: ContactsClient
    public let counterpartyOrgData: CounterpartyOrgDataClient
    public let iataCassOffices: IataCassOfficesClient
    public let members: MembersClient
    public let offChrtOrgData: OffChrtOrgDataClient
    public let privateData: PrivateDataClient
    public let publicData: PublicDataClient
    public let savedViews: SavedViewsClient
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.accounts = AccountsClient(config: config)
        self.airWaybillStockNumbers = AirWaybillStockNumbersClient(config: config)
        self.airlineCargoAccounts = AirlineCargoAccountsClient(config: config)
        self.complianceDocuments = ComplianceDocumentsClient(config: config)
        self.connections = ConnectionsClient(config: config)
        self.contacts = ContactsClient(config: config)
        self.counterpartyOrgData = CounterpartyOrgDataClient(config: config)
        self.iataCassOffices = IataCassOfficesClient(config: config)
        self.members = MembersClient(config: config)
        self.offChrtOrgData = OffChrtOrgDataClient(config: config)
        self.privateData = PrivateDataClient(config: config)
        self.publicData = PublicDataClient(config: config)
        self.savedViews = SavedViewsClient(config: config)
        self.httpClient = HTTPClient(config: config)
    }

    /// Retrieves basic organization information from the authentication service. | () -> (OrgInfoResponse)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.getInfoV1()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getInfoV1(requestOptions: RequestOptions? = nil) async throws -> OrgInfoResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/orgs/info/v1",
            requestOptions: requestOptions,
            responseType: OrgInfoResponse.self
        )
    }

    /// Lists all of the signed-in user's active organizations. | () -> (OrgListRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.listV1()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listV1(requestOptions: RequestOptions? = nil) async throws -> OrgListRes {
        return try await httpClient.performRequest(
            method: .get,
            path: "/orgs/list/v1",
            requestOptions: requestOptions,
            responseType: OrgListRes.self
        )
    }

    /// Lists all members of the caller's organization with their roles and details. Supports search by name, filtering by role and user IDs, sorting, and pagination. | () -> (OrgMemberListRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.listMembersV1(
    ///         filterRole: [
    ///             .owner
    ///         ],
    ///         filterUserIds: [
    ///             "filter_user_ids"
    ///         ],
    ///         sortBy: .firstName,
    ///         sortOrder: .asc,
    ///         page: 1,
    ///         pageSize: 1,
    ///         search: "search"
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter filterRole: Filter by organization role(s)
    /// - Parameter filterUserIds: Filter by user ID(s)
    /// - Parameter sortBy: Field to sort by
    /// - Parameter sortOrder: Sort order (asc or desc)
    /// - Parameter search: Search by first or last name
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listMembersV1(filterRole: [OrgRoleEnum]? = nil, filterUserIds: [String]? = nil, sortBy: OrgMemberSortByEnum? = nil, sortOrder: SortOrderEnum? = nil, page: Int? = nil, pageSize: Int? = nil, search: String? = nil, requestOptions: RequestOptions? = nil) async throws -> OrgMemberListRes {
        return try await httpClient.performRequest(
            method: .get,
            path: "/orgs/members/list/v1",
            queryParams: [
                "filter_role": filterRole.map { .unknown($0) }, 
                "filter_user_ids": filterUserIds.map { .stringArray($0) }, 
                "sort_by": sortBy.map { .string($0.rawValue) }, 
                "sort_order": sortOrder.map { .string($0.rawValue) }, 
                "page": page.map { .int($0) }, 
                "page_size": pageSize.map { .int($0) }, 
                "search": search.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: OrgMemberListRes.self
        )
    }

    /// Returns matching member names and user IDs within the caller's organization. | () -> (list[OrgMemberTypeaheadResult])
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.typeaheadMembersV1(
    ///         query: "query",
    ///         limit: 1
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter query: Typeahead search query
    /// - Parameter limit: Max results per field
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func typeaheadMembersV1(query: String, limit: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> [OrgMemberTypeaheadResult] {
        return try await httpClient.performRequest(
            method: .get,
            path: "/orgs/members/typeahead/v1",
            queryParams: [
                "query": .string(query), 
                "limit": limit.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: [OrgMemberTypeaheadResult].self
        )
    }

    /// Single onboarding entry point. Sets `org_type` in WorkOS JWT metadata (immutable once set) and idempotently creates `org_private_data` + `org_public_data` for the caller's organization. Required `name` and optional `description` and `handle` populate the public doc on first call; later updates go through PATCH /orgs/org_public_data/v1. Returns True on success (including idempotent retries), 400 on org_type conflict or handle collision. | (SetupOrgReq) -> (bool)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.setupOrgV1(request: .init(
    ///         name: "name",
    ///         orgType: .provider
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func setupOrgV1(request: Requests.SetupOrgReq, requestOptions: RequestOptions? = nil) async throws -> Bool {
        return try await httpClient.performRequest(
            method: .post,
            path: "/orgs/setup_org/v1",
            body: request,
            requestOptions: requestOptions,
            responseType: Bool.self
        )
    }

    /// Retrieves the Stripe Connect account ID for the caller's organization. Returns 404 if not set. | () -> (str)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.getStripeConnectAccountIdV1()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getStripeConnectAccountIdV1(requestOptions: RequestOptions? = nil) async throws -> String {
        return try await httpClient.performRequest(
            method: .get,
            path: "/orgs/stripe_connect_account_id/v1",
            requestOptions: requestOptions,
            responseType: String.self
        )
    }
}