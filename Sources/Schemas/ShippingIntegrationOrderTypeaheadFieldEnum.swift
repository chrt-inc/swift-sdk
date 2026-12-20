import Foundation

public enum ShippingIntegrationOrderTypeaheadFieldEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case integrationOrderId
    case referenceNumbers
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.integrationOrderId, .referenceNumbers]

    public init(rawValue: String) {
        switch rawValue {
        case "integration_order_id": self = .integrationOrderId
        case "reference_numbers": self = .referenceNumbers
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .integrationOrderId: return "integration_order_id"
        case .referenceNumbers: return "reference_numbers"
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