import Foundation

public final class GooglePlacesClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Suggests up to five Google Maps places for partly typed text, best match first. Get the picked one's location from the place details route. | (GooglePlacesAutocompleteReq) -> (GooglePlacesAutocompleteRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.integrations.googlePlaces.autocompleteV1(request: .init(
    ///         query: "query",
    ///         sessionToken: "session_token"
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func autocompleteV1(request: Requests.GooglePlacesAutocompleteReq, requestOptions: RequestOptions? = nil) async throws -> GooglePlacesAutocompleteRes {
        return try await httpClient.performRequest(
            method: .post,
            path: "/integrations/google_places/autocomplete/v1",
            body: request,
            requestOptions: requestOptions,
            responseType: GooglePlacesAutocompleteRes.self
        )
    }

    /// Gets the location of a suggested Google Maps place, ready to save on a task. The location has no place name; use the suggestion's main_text. | () -> (LocationFeature)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.integrations.googlePlaces.getPlaceDetailsV1(
    ///         googlePlaceId: "google_place_id",
    ///         sessionToken: "session_token"
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getPlaceDetailsV1(googlePlaceId: String, sessionToken: String, requestOptions: RequestOptions? = nil) async throws -> LocationFeature {
        return try await httpClient.performRequest(
            method: .get,
            path: "/integrations/google_places/place_details/v1/\(googlePlaceId)",
            queryParams: [
                "session_token": .string(sessionToken)
            ],
            requestOptions: requestOptions,
            responseType: LocationFeature.self
        )
    }

    /// Searches Google Maps for places by name or address, best match first, each with a location ready to save on a task. | (GooglePlacesTextSearchReq) -> (GooglePlacesTextSearchRes)
    ///
    /// ```swift
    /// import Foundation
    /// import Chrt
    ///
    /// private func main() async throws {
    ///     let client = ChrtClient(token: "<token>")
    ///
    ///     _ = try await client.integrations.googlePlaces.textSearchV1(request: .init(query: "query"))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func textSearchV1(request: Requests.GooglePlacesTextSearchReq, requestOptions: RequestOptions? = nil) async throws -> GooglePlacesTextSearchRes {
        return try await httpClient.performRequest(
            method: .post,
            path: "/integrations/google_places/text_search/v1",
            body: request,
            requestOptions: requestOptions,
            responseType: GooglePlacesTextSearchRes.self
        )
    }
}