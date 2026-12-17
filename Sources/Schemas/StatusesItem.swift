import Foundation

public enum StatusesItem: Codable, Hashable, Sendable {
    case orderStatusEnum1(OrderStatusEnum1)
    case taskGroupStatusEnum1(TaskGroupStatusEnum1)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(OrderStatusEnum1.self) {
            self = .orderStatusEnum1(value)
        } else if let value = try? container.decode(TaskGroupStatusEnum1.self) {
            self = .taskGroupStatusEnum1(value)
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
        case .orderStatusEnum1(let value):
            try container.encode(value)
        case .taskGroupStatusEnum1(let value):
            try container.encode(value)
        }
    }
}