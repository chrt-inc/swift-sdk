import Foundation

public enum ChrtGptActionEnum: String, Codable, Hashable, CaseIterable, Sendable {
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
}