import Foundation

public enum NotificationPreviewAudienceEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case wholeOrder
    case executor
    case driver
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.wholeOrder, .executor, .driver]

    public init(rawValue: String) {
        switch rawValue {
        case "whole_order": self = .wholeOrder
        case "executor": self = .executor
        case "driver": self = .driver
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .wholeOrder: return "whole_order"
        case .executor: return "executor"
        case .driver: return "driver"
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