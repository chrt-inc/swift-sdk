import Foundation

public enum ReelablesAssetSortByEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case assetId
    case name
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.assetId, .name]

    public init(rawValue: String) {
        switch rawValue {
        case "asset_id": self = .assetId
        case "name": self = .name
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .assetId: return "asset_id"
        case .name: return "name"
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