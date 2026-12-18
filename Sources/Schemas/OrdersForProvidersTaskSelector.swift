import Foundation

public enum OrdersForProvidersTaskSelector: String, Codable, Hashable, CaseIterable, Sendable {
    case any
    case firstPickup = "first_pickup"
    case lastDelivery = "last_delivery"
}