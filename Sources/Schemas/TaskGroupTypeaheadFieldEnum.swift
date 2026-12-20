import Foundation

public enum TaskGroupTypeaheadFieldEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case orderShortId
    case shortId
    case orderOffChrtReferenceId
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.orderShortId, .shortId, .orderOffChrtReferenceId]

    public init(rawValue: String) {
        switch rawValue {
        case "order_short_id": self = .orderShortId
        case "short_id": self = .shortId
        case "order_off_chrt_reference_id": self = .orderOffChrtReferenceId
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .orderShortId: return "order_short_id"
        case .shortId: return "short_id"
        case .orderOffChrtReferenceId: return "order_off_chrt_reference_id"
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