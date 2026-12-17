import Foundation

extension Requests {
    public struct GooglePlacesAutocompleteReq: Codable, Hashable, Sendable {
        public let query: String
        /// Identifies one address pick: send the same one to autocomplete and place details, then start a new one.
        public let sessionToken: String
        /// Favors places near the user. Without it, Google favors places near the server.
        public let userLocation: GooglePlaceLatLng1?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            query: String,
            sessionToken: String,
            userLocation: GooglePlaceLatLng1? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.query = query
            self.sessionToken = sessionToken
            self.userLocation = userLocation
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.query = try container.decode(String.self, forKey: .query)
            self.sessionToken = try container.decode(String.self, forKey: .sessionToken)
            self.userLocation = try container.decodeIfPresent(GooglePlaceLatLng1.self, forKey: .userLocation)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.query, forKey: .query)
            try container.encode(self.sessionToken, forKey: .sessionToken)
            try container.encodeIfPresent(self.userLocation, forKey: .userLocation)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case query
            case sessionToken = "session_token"
            case userLocation = "user_location"
        }
    }
}