import Foundation

public enum LibraryActionEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case listProviderOrdersTableViews
    case createProviderOrdersTableView
    case readProviderOrdersTableView
    case updateProviderOrdersTableView
    case deleteProviderOrdersTableView
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.listProviderOrdersTableViews, .createProviderOrdersTableView, .readProviderOrdersTableView, .updateProviderOrdersTableView, .deleteProviderOrdersTableView]

    public init(rawValue: String) {
        switch rawValue {
        case "listProviderOrdersTableViews": self = .listProviderOrdersTableViews
        case "createProviderOrdersTableView": self = .createProviderOrdersTableView
        case "readProviderOrdersTableView": self = .readProviderOrdersTableView
        case "updateProviderOrdersTableView": self = .updateProviderOrdersTableView
        case "deleteProviderOrdersTableView": self = .deleteProviderOrdersTableView
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .listProviderOrdersTableViews: return "listProviderOrdersTableViews"
        case .createProviderOrdersTableView: return "createProviderOrdersTableView"
        case .readProviderOrdersTableView: return "readProviderOrdersTableView"
        case .updateProviderOrdersTableView: return "updateProviderOrdersTableView"
        case .deleteProviderOrdersTableView: return "deleteProviderOrdersTableView"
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