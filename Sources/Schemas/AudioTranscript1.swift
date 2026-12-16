import Foundation

/// Verbatim transcript state stored on an audio or video attachment's metadata.
///
/// `text == ""` with `status == COMPLETED` means the recording had no speech.
/// `None` on the parent metadata means the attachment is not audio or video, is too large, or predates transcription.
public struct AudioTranscript1: Codable, Hashable, Sendable {
    public let model: String?
    public let schemaVersion: Int?
    public let status: AudioTranscriptStatusEnum1
    public let text: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        model: String? = nil,
        schemaVersion: Int? = nil,
        status: AudioTranscriptStatusEnum1,
        text: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.model = model
        self.schemaVersion = schemaVersion
        self.status = status
        self.text = text
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.model = try container.decodeIfPresent(String.self, forKey: .model)
        self.schemaVersion = try container.decodeIfPresent(Int.self, forKey: .schemaVersion)
        self.status = try container.decode(AudioTranscriptStatusEnum1.self, forKey: .status)
        self.text = try container.decodeIfPresent(String.self, forKey: .text)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.model, forKey: .model)
        try container.encodeIfPresent(self.schemaVersion, forKey: .schemaVersion)
        try container.encode(self.status, forKey: .status)
        try container.encodeIfPresent(self.text, forKey: .text)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case model
        case schemaVersion = "schema_version"
        case status
        case text
    }
}