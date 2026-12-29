import Foundation

public final class LibraryClient: Sendable {
    public let providerOrdersTableViews: ProviderOrdersTableViewsClient
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.providerOrdersTableViews = ProviderOrdersTableViewsClient(config: config)
        self.httpClient = HTTPClient(config: config)
    }
}