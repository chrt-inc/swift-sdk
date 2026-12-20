import Foundation

public enum ChrtGptActionEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case listConversations
    case readConversation
    case updateConversationTitle
    case deleteConversation
    case startDictation
    case rewriteText
    case startVoiceCall
    case sendMessage
    case addConversationS3Object
    case readConversationS3ObjectMetadata
    case readConversationS3Object
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.listConversations, .readConversation, .updateConversationTitle, .deleteConversation, .startDictation, .rewriteText, .startVoiceCall, .sendMessage, .addConversationS3Object, .readConversationS3ObjectMetadata, .readConversationS3Object]

    public init(rawValue: String) {
        switch rawValue {
        case "listConversations": self = .listConversations
        case "readConversation": self = .readConversation
        case "updateConversationTitle": self = .updateConversationTitle
        case "deleteConversation": self = .deleteConversation
        case "startDictation": self = .startDictation
        case "rewriteText": self = .rewriteText
        case "startVoiceCall": self = .startVoiceCall
        case "sendMessage": self = .sendMessage
        case "addConversationS3Object": self = .addConversationS3Object
        case "readConversationS3ObjectMetadata": self = .readConversationS3ObjectMetadata
        case "readConversationS3Object": self = .readConversationS3Object
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .listConversations: return "listConversations"
        case .readConversation: return "readConversation"
        case .updateConversationTitle: return "updateConversationTitle"
        case .deleteConversation: return "deleteConversation"
        case .startDictation: return "startDictation"
        case .rewriteText: return "rewriteText"
        case .startVoiceCall: return "startVoiceCall"
        case .sendMessage: return "sendMessage"
        case .addConversationS3Object: return "addConversationS3Object"
        case .readConversationS3ObjectMetadata: return "readConversationS3ObjectMetadata"
        case .readConversationS3Object: return "readConversationS3Object"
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