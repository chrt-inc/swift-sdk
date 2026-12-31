import Foundation

public final class CredentialInfoClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Returns the caller's verified identity and the unverified claims of the credential it presented. | () -> (CredentialInfoRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.users.credentialInfo.getV1()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getV1(requestOptions: RequestOptions? = nil) async throws -> CredentialInfoRes {
        return try await httpClient.performRequest(
            method: .get,
            path: "/users/credential_info/v1",
            requestOptions: requestOptions,
            responseType: CredentialInfoRes.self
        )
    }
}