import Foundation

public final class LibraryClient: Sendable {
    public let tableViews: TableViewsClient
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.tableViews = TableViewsClient(config: config)
        self.httpClient = HTTPClient(config: config)
    }
}