import Foundation

public final class UsersClient_: Sendable {
    public let privateData: UsersPrivateDataClient
    public let publicData: UsersPublicDataClient
    public let settings: SettingsClient
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.privateData = UsersPrivateDataClient(config: config)
        self.publicData = UsersPublicDataClient(config: config)
        self.settings = SettingsClient(config: config)
        self.httpClient = HTTPClient(config: config)
    }
}