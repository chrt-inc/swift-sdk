import Foundation

/// Activity event types.
///
/// NOTE: there is no assignment event, so an order moving to `ASSIGNED` leaves no
/// trace here and status cannot be reconstructed from this log.
public enum CourieOrderEventEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case created
    case pickedUp
    case droppedOff
    case returnedToPickUp
    case attempted
    case completed
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.created, .pickedUp, .droppedOff, .returnedToPickUp, .attempted, .completed]

    public init(rawValue: String) {
        switch rawValue {
        case "CREATED": self = .created
        case "PICKED_UP": self = .pickedUp
        case "DROPPED_OFF": self = .droppedOff
        case "RETURNED_TO_PICK_UP": self = .returnedToPickUp
        case "ATTEMPTED": self = .attempted
        case "COMPLETED": self = .completed
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .created: return "CREATED"
        case .pickedUp: return "PICKED_UP"
        case .droppedOff: return "DROPPED_OFF"
        case .returnedToPickUp: return "RETURNED_TO_PICK_UP"
        case .attempted: return "ATTEMPTED"
        case .completed: return "COMPLETED"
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