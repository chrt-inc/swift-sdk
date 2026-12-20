import Foundation

public enum TrackingDeviceTypeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case d15NTag
    case mtb06Label
    case t3DTag
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.d15NTag, .mtb06Label, .t3DTag]

    public init(rawValue: String) {
        switch rawValue {
        case "D15N-tag": self = .d15NTag
        case "MTB06-label": self = .mtb06Label
        case "T3-D-tag": self = .t3DTag
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .d15NTag: return "D15N-tag"
        case .mtb06Label: return "MTB06-label"
        case .t3DTag: return "T3-D-tag"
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