import Foundation

public enum TableQueryPreflightEvent: Codable, Hashable, Sendable {
    case completed(TableQueryPreflightCompletedEvent)
    case error(TableQueryPreflightErrorEvent)
    case queryResolved(TableQueryPreflightDecisionEvent)
    case started(TableQueryPreflightStartedEvent)

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminant = try container.decode(String.self, forKey: .type)
        switch discriminant {
        case "completed":
            self = .completed(try TableQueryPreflightCompletedEvent(from: decoder))
        case "error":
            self = .error(try TableQueryPreflightErrorEvent(from: decoder))
        case "query_resolved":
            self = .queryResolved(try TableQueryPreflightDecisionEvent(from: decoder))
        case "started":
            self = .started(try TableQueryPreflightStartedEvent(from: decoder))
        default:
            throw DecodingError.dataCorrupted(
                DecodingError.Context(
                    codingPath: decoder.codingPath,
                    debugDescription: "Unknown shape discriminant value: \(discriminant)"
                )
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case .completed(let data):
            try container.encode("completed", forKey: .type)
            try data.encode(to: encoder)
        case .error(let data):
            try container.encode("error", forKey: .type)
            try data.encode(to: encoder)
        case .queryResolved(let data):
            try container.encode("query_resolved", forKey: .type)
            try data.encode(to: encoder)
        case .started(let data):
            try container.encode("started", forKey: .type)
            try data.encode(to: encoder)
        }
    }

    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
    }
}