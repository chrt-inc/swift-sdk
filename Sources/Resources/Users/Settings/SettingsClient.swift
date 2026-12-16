import Foundation

public final class SettingsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Resets user settings for the caller back to their default values, creating them if none exist. | () -> (UserSettings1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.users.settings.resetV1()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func resetV1(requestOptions: RequestOptions? = nil) async throws -> UserSettings1 {
        return try await httpClient.performRequest(
            method: .put,
            path: "/users/user_settings/reset/v1",
            requestOptions: requestOptions,
            responseType: UserSettings1.self
        )
    }

    /// Retrieves user settings for the caller. | () -> (UserSettings1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.users.settings.getV1()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getV1(requestOptions: RequestOptions? = nil) async throws -> UserSettings1 {
        return try await httpClient.performRequest(
            method: .get,
            path: "/users/user_settings/v1",
            requestOptions: requestOptions,
            responseType: UserSettings1.self
        )
    }

    /// Creates user settings for the caller. | (UserSettingsClientCreate1) -> (UserSettings1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.users.settings.createV1(request: .init(schemaVersion: 1))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createV1(request: Requests.UserSettingsClientCreate1, requestOptions: RequestOptions? = nil) async throws -> UserSettings1 {
        return try await httpClient.performRequest(
            method: .post,
            path: "/users/user_settings/v1",
            body: request,
            requestOptions: requestOptions,
            responseType: UserSettings1.self
        )
    }

    /// Updates user settings for the caller, creating them from defaults if none exist. | (UserSettingsClientUpdate1) -> (UserSettings1)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.users.settings.updateV1(request: .init())
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func updateV1(request: Requests.UserSettingsClientUpdate1, requestOptions: RequestOptions? = nil) async throws -> UserSettings1 {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/users/user_settings/v1",
            body: request,
            requestOptions: requestOptions,
            responseType: UserSettings1.self
        )
    }
}