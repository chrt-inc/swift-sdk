import Foundation

/// Use this class to access the different functions within the SDK. You can instantiate any number of clients with different configuration that will propagate to these functions.
public final class ChrtClient: Sendable {
    public let ai: AiClient
    public let charlie: CharlieClient
    public let chrtGpt: ChrtGptClient
    public let flights: FlightsClient
    public let orgs: OrgsClient
    public let utils: UtilsClient
    public let analytics: AnalyticsClient
    public let authz: AuthzClient
    public let billing: BillingClient
    public let billingNew: BillingNewClient
    public let cargoOnFlightIntegrations: CargoOnFlightIntegrationsClient
    public let integrations: IntegrationsClient
    public let library: LibraryClient
    public let listing: ListingClient
    public let notifications: NotificationsClient
    public let operations: OperationsClient
    public let shipping: ShippingClient_
    public let shippingIntegrations: ShippingIntegrationsClient
    public let tracking: TrackingClient
    public let trackingIntegrations: TrackingIntegrationsClient
    public let users: UsersClient_
    private let httpClient: HTTPClient

    /// Initialize the client with the specified configuration and a static bearer token.
    ///
    /// - Parameter baseURL: The base URL to use for requests from the client. If not provided, the default base URL will be used.
    /// - Parameter token: Bearer token for authentication. If provided, will be sent as "Bearer {token}" in Authorization header.
    /// - Parameter headers: Additional headers to send with each request.
    /// - Parameter timeout: Request timeout in seconds. Defaults to 60 seconds. Ignored if a custom `urlSession` is provided.
    /// - Parameter maxRetries: Maximum number of retries for failed requests. Defaults to 2.
    /// - Parameter urlSession: Custom `URLSession` to use for requests. If not provided, a default session will be created with the specified timeout.
    public convenience init(
        baseURL: String = ChrtEnvironment.local.rawValue,
        token: String? = nil,
        headers: [String: String]? = nil,
        timeout: Int? = nil,
        maxRetries: Int? = nil,
        urlSession: Networking.URLSession? = nil
    ) {
        self.init(
            baseURL: baseURL,
            headerAuth: nil,
            bearerAuth: token.map {
                .init(token: .staticToken($0))
            },
            basicAuth: nil,
            headers: headers,
            timeout: timeout,
            maxRetries: maxRetries,
            urlSession: urlSession
        )
    }

    /// Initialize the client with the specified configuration and an async bearer token provider.
    ///
    /// - Parameter baseURL: The base URL to use for requests from the client. If not provided, the default base URL will be used.
    /// - Parameter token: An async function that returns the bearer token for authentication. If provided, will be sent as "Bearer {token}" in Authorization header.
    /// - Parameter headers: Additional headers to send with each request.
    /// - Parameter timeout: Request timeout in seconds. Defaults to 60 seconds. Ignored if a custom `urlSession` is provided.
    /// - Parameter maxRetries: Maximum number of retries for failed requests. Defaults to 2.
    /// - Parameter urlSession: Custom `URLSession` to use for requests. If not provided, a default session will be created with the specified timeout.
    public convenience init(
        baseURL: String = ChrtEnvironment.local.rawValue,
        token: ClientConfig.CredentialProvider? = nil,
        headers: [String: String]? = nil,
        timeout: Int? = nil,
        maxRetries: Int? = nil,
        urlSession: Networking.URLSession? = nil
    ) {
        self.init(
            baseURL: baseURL,
            headerAuth: nil,
            bearerAuth: token.map {
                .init(token: .provider($0))
            },
            basicAuth: nil,
            headers: headers,
            timeout: timeout,
            maxRetries: maxRetries,
            urlSession: urlSession
        )
    }

    init(
        baseURL: String,
        headerAuth: ClientConfig.HeaderAuth? = nil,
        bearerAuth: ClientConfig.BearerAuth? = nil,
        basicAuth: ClientConfig.BasicAuth? = nil,
        headers: [String: String]? = nil,
        timeout: Int? = nil,
        maxRetries: Int? = nil,
        urlSession: Networking.URLSession? = nil
    ) {
        let config = ClientConfig(
            baseURL: baseURL,
            headerAuth: headerAuth,
            bearerAuth: bearerAuth,
            basicAuth: basicAuth,
            headers: headers,
            timeout: timeout,
            maxRetries: maxRetries,
            urlSession: urlSession
        )
        self.ai = AiClient(config: config)
        self.charlie = CharlieClient(config: config)
        self.chrtGpt = ChrtGptClient(config: config)
        self.flights = FlightsClient(config: config)
        self.orgs = OrgsClient(config: config)
        self.utils = UtilsClient(config: config)
        self.analytics = AnalyticsClient(config: config)
        self.authz = AuthzClient(config: config)
        self.billing = BillingClient(config: config)
        self.billingNew = BillingNewClient(config: config)
        self.cargoOnFlightIntegrations = CargoOnFlightIntegrationsClient(config: config)
        self.integrations = IntegrationsClient(config: config)
        self.library = LibraryClient(config: config)
        self.listing = ListingClient(config: config)
        self.notifications = NotificationsClient(config: config)
        self.operations = OperationsClient(config: config)
        self.shipping = ShippingClient_(config: config)
        self.shippingIntegrations = ShippingIntegrationsClient(config: config)
        self.tracking = TrackingClient(config: config)
        self.trackingIntegrations = TrackingIntegrationsClient(config: config)
        self.users = UsersClient_(config: config)
        self.httpClient = HTTPClient(config: config)
    }
}