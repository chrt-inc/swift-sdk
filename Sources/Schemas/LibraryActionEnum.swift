import Foundation

public enum LibraryActionEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case listTableViews
    case createTableView
    case readTableView
    case updateTableView
    case deleteTableView
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.listTableViews, .createTableView, .readTableView, .updateTableView, .deleteTableView]

    public init(rawValue: String) {
        switch rawValue {
        case "listTableViews": self = .listTableViews
        case "createTableView": self = .createTableView
        case "readTableView": self = .readTableView
        case "updateTableView": self = .updateTableView
        case "deleteTableView": self = .deleteTableView
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .listTableViews: return "listTableViews"
        case .createTableView: return "createTableView"
        case .readTableView: return "readTableView"
        case .updateTableView: return "updateTableView"
        case .deleteTableView: return "deleteTableView"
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