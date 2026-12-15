import Foundation

extension Requests {
    public struct OrderOnboardCourierServiceDurationUpdateReq: Codable, Hashable, Sendable {
        public let days: Int
        public let nights: Int
        public let taskGroupId: String
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            days: Int,
            nights: Int,
            taskGroupId: String,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.days = days
            self.nights = nights
            self.taskGroupId = taskGroupId
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.days = try container.decode(Int.self, forKey: .days)
            self.nights = try container.decode(Int.self, forKey: .nights)
            self.taskGroupId = try container.decode(String.self, forKey: .taskGroupId)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.days, forKey: .days)
            try container.encode(self.nights, forKey: .nights)
            try container.encode(self.taskGroupId, forKey: .taskGroupId)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case days
            case nights
            case taskGroupId = "task_group_id"
        }
    }
}