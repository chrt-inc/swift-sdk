import Foundation

public enum CallerCredentialTypeEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case sessionJwt
    case mcpOauthJwt
    case apiKey
    case internalDelegationJwt
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.sessionJwt, .mcpOauthJwt, .apiKey, .internalDelegationJwt]

    public init(rawValue: String) {
        switch rawValue {
        case "session_jwt": self = .sessionJwt
        case "mcp_oauth_jwt": self = .mcpOauthJwt
        case "api_key": self = .apiKey
        case "internal_delegation_jwt": self = .internalDelegationJwt
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .sessionJwt: return "session_jwt"
        case .mcpOauthJwt: return "mcp_oauth_jwt"
        case .apiKey: return "api_key"
        case .internalDelegationJwt: return "internal_delegation_jwt"
        case .__unknown(let rawValue): return rawValue
        }
    }

    public init(from decoder: Decoder) throws {
        self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}