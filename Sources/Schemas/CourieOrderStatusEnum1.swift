import Foundation

/// Courie's own order status.
///
/// The spec documents these only as a bare enum list with no per-value meaning.
/// `IN_TRANSIT`, `ON_HOLD` and `DELETED` have not been observed live. `unified.py`
/// derives progress from the pickup milestone rather than this field.
public enum CourieOrderStatusEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case created
    case assigned
    case inTransit
    case completed
    case attempted
    case onHold
    case deleted
    case failed
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.created, .assigned, .inTransit, .completed, .attempted, .onHold, .deleted, .failed]

    public init(rawValue: String) {
        switch rawValue {
        case "CREATED": self = .created
        case "ASSIGNED": self = .assigned
        case "IN_TRANSIT": self = .inTransit
        case "COMPLETED": self = .completed
        case "ATTEMPTED": self = .attempted
        case "ON_HOLD": self = .onHold
        case "DELETED": self = .deleted
        case "FAILED": self = .failed
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .created: return "CREATED"
        case .assigned: return "ASSIGNED"
        case .inTransit: return "IN_TRANSIT"
        case .completed: return "COMPLETED"
        case .attempted: return "ATTEMPTED"
        case .onHold: return "ON_HOLD"
        case .deleted: return "DELETED"
        case .failed: return "FAILED"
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