import Foundation

public enum ForbiddenRes: Codable, Hashable, Sendable {
    case cedarDenialRes(CedarDenialRes)
    case forbiddenDenialRes(ForbiddenDenialRes)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(CedarDenialRes.self) {
            self = .cedarDenialRes(value)
        } else if let value = try? container.decode(ForbiddenDenialRes.self) {
            self = .forbiddenDenialRes(value)
        } else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Unexpected value."
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        switch self {
        case .cedarDenialRes(let value):
            try container.encode(value)
        case .forbiddenDenialRes(let value):
            try container.encode(value)
        }
    }
}