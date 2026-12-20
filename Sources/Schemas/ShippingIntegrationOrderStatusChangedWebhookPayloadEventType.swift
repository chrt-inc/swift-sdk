import Foundation

/// The order status event that occurred
public enum ShippingIntegrationOrderStatusChangedWebhookPayloadEventType: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case shippingIntegrationOrderStaged
    case shippingIntegrationOrderInProgress
    case shippingIntegrationOrderCompleted
    case shippingIntegrationOrderException
    case shippingIntegrationOrderCancelled
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.shippingIntegrationOrderStaged, .shippingIntegrationOrderInProgress, .shippingIntegrationOrderCompleted, .shippingIntegrationOrderException, .shippingIntegrationOrderCancelled]

    public init(rawValue: String) {
        switch rawValue {
        case "shipping_integration.order.staged": self = .shippingIntegrationOrderStaged
        case "shipping_integration.order.in_progress": self = .shippingIntegrationOrderInProgress
        case "shipping_integration.order.completed": self = .shippingIntegrationOrderCompleted
        case "shipping_integration.order.exception": self = .shippingIntegrationOrderException
        case "shipping_integration.order.cancelled": self = .shippingIntegrationOrderCancelled
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .shippingIntegrationOrderStaged: return "shipping_integration.order.staged"
        case .shippingIntegrationOrderInProgress: return "shipping_integration.order.in_progress"
        case .shippingIntegrationOrderCompleted: return "shipping_integration.order.completed"
        case .shippingIntegrationOrderException: return "shipping_integration.order.exception"
        case .shippingIntegrationOrderCancelled: return "shipping_integration.order.cancelled"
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