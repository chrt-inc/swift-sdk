import Foundation

/// The IAC printed on the org's tender security forms: the slice of OrgPrivateData1 anyone who reads orders may see.
public struct OrgIacRes: Codable, Hashable, Sendable {
    public let iacLegalName: String?
    public let tsaAssignedNumber: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        iacLegalName: String? = nil,
        tsaAssignedNumber: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.iacLegalName = iacLegalName
        self.tsaAssignedNumber = tsaAssignedNumber
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.iacLegalName = try container.decodeIfPresent(String.self, forKey: .iacLegalName)
        self.tsaAssignedNumber = try container.decodeIfPresent(String.self, forKey: .tsaAssignedNumber)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.iacLegalName, forKey: .iacLegalName)
        try container.encodeIfPresent(self.tsaAssignedNumber, forKey: .tsaAssignedNumber)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case iacLegalName = "iac_legal_name"
        case tsaAssignedNumber = "tsa_assigned_number"
    }
}