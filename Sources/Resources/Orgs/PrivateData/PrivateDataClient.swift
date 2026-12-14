import Foundation

public final class PrivateDataClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Retrieves the IAC legal name and TSA assigned number printed on the caller's provider organization's tender security forms. Readable by anyone who can read orders; the full private data stays with compliance managers. | () -> (OrgIacRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.privateData.getIacV1()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getIacV1(requestOptions: RequestOptions? = nil) async throws -> OrgIacRes {
        return try await httpClient.performRequest(
            method: .get,
            path: "/orgs/org_private_data/iac/v1",
            requestOptions: requestOptions,
            responseType: OrgIacRes.self
        )
    }

    /// Retrieves private organization data for the caller's organization. | () -> (OrgPrivateData1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.privateData.getV1()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getV1(requestOptions: RequestOptions? = nil) async throws -> OrgPrivateData1 {
        return try await httpClient.performRequest(
            method: .get,
            path: "/orgs/org_private_data/v1",
            requestOptions: requestOptions,
            responseType: OrgPrivateData1.self
        )
    }

    /// Updates the IAC legal name and TSA assigned number printed on the caller's tender security forms. | (OrgPrivateDataClientUpdate1) -> (OrgPrivateData1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.orgs.privateData.updateV1(request: .init())
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func updateV1(request: Requests.OrgPrivateDataClientUpdate1, requestOptions: RequestOptions? = nil) async throws -> OrgPrivateData1 {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/orgs/org_private_data/v1",
            body: request,
            requestOptions: requestOptions,
            responseType: OrgPrivateData1.self
        )
    }
}