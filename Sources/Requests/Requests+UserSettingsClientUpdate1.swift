import Foundation

extension Requests {
    public struct UserSettingsClientUpdate1: Codable, Hashable, Sendable {
        public let theme: UserSettingsThemeEnum1?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            theme: UserSettingsThemeEnum1? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.theme = theme
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.theme = try container.decodeIfPresent(UserSettingsThemeEnum1.self, forKey: .theme)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.theme, forKey: .theme)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case theme
        }
    }
}