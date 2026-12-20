import Foundation

public enum ChrtGptConversationS3ObjectTypeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case image
    case pdf
    case document
    case presentation
    case spreadsheet
    case audio
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.image, .pdf, .document, .presentation, .spreadsheet, .audio]

    public init(rawValue: String) {
        switch rawValue {
        case "image": self = .image
        case "pdf": self = .pdf
        case "document": self = .document
        case "presentation": self = .presentation
        case "spreadsheet": self = .spreadsheet
        case "audio": self = .audio
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .image: return "image"
        case .pdf: return "pdf"
        case .document: return "document"
        case .presentation: return "presentation"
        case .spreadsheet: return "spreadsheet"
        case .audio: return "audio"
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