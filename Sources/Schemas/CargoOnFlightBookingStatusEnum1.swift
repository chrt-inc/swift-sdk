import Foundation

public enum CargoOnFlightBookingStatusEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case draft
    case requested
    case confirmed
    case rejected
    case failed
    case cancellationRequested
    case cancelled
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.draft, .requested, .confirmed, .rejected, .failed, .cancellationRequested, .cancelled]

    public init(rawValue: String) {
        switch rawValue {
        case "draft": self = .draft
        case "requested": self = .requested
        case "confirmed": self = .confirmed
        case "rejected": self = .rejected
        case "failed": self = .failed
        case "cancellation_requested": self = .cancellationRequested
        case "cancelled": self = .cancelled
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .draft: return "draft"
        case .requested: return "requested"
        case .confirmed: return "confirmed"
        case .rejected: return "rejected"
        case .failed: return "failed"
        case .cancellationRequested: return "cancellation_requested"
        case .cancelled: return "cancelled"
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