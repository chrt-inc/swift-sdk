import Foundation

public struct ForbiddenDenialRes: Codable, Hashable, Sendable {
    public let code: Forbidden
    public let detail: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        code: Forbidden,
        detail: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.code = code
        self.detail = detail
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.code = try container.decode(Forbidden.self, forKey: .code)
        self.detail = try container.decode(String.self, forKey: .detail)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.code, forKey: .code)
        try container.encode(self.detail, forKey: .detail)
    }

    public enum Forbidden: String, Codable, Hashable, CaseIterable, Sendable {
        case forbidden
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case code
        case detail
    }
}