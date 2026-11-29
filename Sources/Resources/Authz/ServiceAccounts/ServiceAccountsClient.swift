import Foundation

public final class ServiceAccountsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Creates an API key for a service account; the secret is returned only once. | authz: cedar=createServiceAccountApiKey | (AuthzServiceAccountApiKeyCreateReq) -> (AuthzServiceAccountApiKeyCreateRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.authz.serviceAccounts.createApiKeyV1(
    ///         userId: "user_id",
    ///         request: .init(name: "name")
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter userId: Must be a string starting with `user_`
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createApiKeyV1(userId: String, request: Requests.AuthzServiceAccountApiKeyCreateReq, requestOptions: RequestOptions? = nil) async throws -> AuthzServiceAccountApiKeyCreateRes {
        return try await httpClient.performRequest(
            method: .post,
            path: "/authz/service_accounts/api_keys/create/v1/\(userId)",
            body: request,
            requestOptions: requestOptions,
            responseType: AuthzServiceAccountApiKeyCreateRes.self
        )
    }

    /// Lists the caller's organization API keys that no service account holds yet; they can't act until linked. | authz: cedar=listUnlinkedApiKeys | () -> (list[AuthzUnlinkedApiKeyRes])
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.authz.serviceAccounts.listUnlinkedApiKeysV1()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listUnlinkedApiKeysV1(requestOptions: RequestOptions? = nil) async throws -> [AuthzUnlinkedApiKeyRes] {
        return try await httpClient.performRequest(
            method: .get,
            path: "/authz/service_accounts/api_keys/unlinked/list/v1",
            requestOptions: requestOptions,
            responseType: [AuthzUnlinkedApiKeyRes].self
        )
    }

    /// Links an existing API key of the caller's organization to a service account. | authz: cedar=linkServiceAccountApiKey | () -> (User1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.authz.serviceAccounts.linkApiKeyV1(
    ///         userId: "user_id",
    ///         apiKeyId: "api_key_id"
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter userId: Must be a string starting with `user_`
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func linkApiKeyV1(userId: String, apiKeyId: String, requestOptions: RequestOptions? = nil) async throws -> User1 {
        return try await httpClient.performRequest(
            method: .put,
            path: "/authz/service_accounts/api_keys/v1/\(userId)/\(apiKeyId)",
            requestOptions: requestOptions,
            responseType: User1.self
        )
    }

    /// Revokes a service account's API key so it can no longer authenticate. | authz: cedar=revokeServiceAccountApiKey | () -> (User1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.authz.serviceAccounts.revokeApiKeyV1(
    ///         userId: "user_id",
    ///         apiKeyId: "api_key_id"
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter userId: Must be a string starting with `user_`
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func revokeApiKeyV1(userId: String, apiKeyId: String, requestOptions: RequestOptions? = nil) async throws -> User1 {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/authz/service_accounts/api_keys/v1/\(userId)/\(apiKeyId)",
            requestOptions: requestOptions,
            responseType: User1.self
        )
    }

    /// Creates a service account in the caller's organization; API keys linked to it act with its roles. | authz: cedar=createServiceAccount | (AuthzServiceAccountCreateReq) -> (User1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.authz.serviceAccounts.createV1(request: .init(displayName: "display_name"))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createV1(request: Requests.AuthzServiceAccountCreateReq, requestOptions: RequestOptions? = nil) async throws -> User1 {
        return try await httpClient.performRequest(
            method: .post,
            path: "/authz/service_accounts/create/v1",
            body: request,
            requestOptions: requestOptions,
            responseType: User1.self
        )
    }
}