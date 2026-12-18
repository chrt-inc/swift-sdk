import Foundation

public enum OrdersForProvidersQuery: Codable, Hashable, Sendable {
    case shippingOrdersExpandedListByTaskForProviderOperatorsV1(OrdersForProvidersListByTaskQuery)
    case shippingOrdersExpandedListForProviderOperatorsV2(OrdersForProvidersListQuery)
    case shippingOrdersExpandedSearchByTaskForProviderOperatorsV1(OrdersForProvidersSearchByTaskQuery)
    case shippingOrdersExpandedSearchForProviderOperatorsV1(OrdersForProvidersSearchQuery)

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminant = try container.decode(String.self, forKey: .method)
        switch discriminant {
        case "shipping.orders.expanded.list_by_task_for_provider_operators_v1":
            self = .shippingOrdersExpandedListByTaskForProviderOperatorsV1(try OrdersForProvidersListByTaskQuery(from: decoder))
        case "shipping.orders.expanded.list_for_provider_operators_v2":
            self = .shippingOrdersExpandedListForProviderOperatorsV2(try OrdersForProvidersListQuery(from: decoder))
        case "shipping.orders.expanded.search_by_task_for_provider_operators_v1":
            self = .shippingOrdersExpandedSearchByTaskForProviderOperatorsV1(try OrdersForProvidersSearchByTaskQuery(from: decoder))
        case "shipping.orders.expanded.search_for_provider_operators_v1":
            self = .shippingOrdersExpandedSearchForProviderOperatorsV1(try OrdersForProvidersSearchQuery(from: decoder))
        default:
            throw DecodingError.dataCorrupted(
                DecodingError.Context(
                    codingPath: decoder.codingPath,
                    debugDescription: "Unknown shape discriminant value: \(discriminant)"
                )
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case .shippingOrdersExpandedListByTaskForProviderOperatorsV1(let data):
            try container.encode("shipping.orders.expanded.list_by_task_for_provider_operators_v1", forKey: .method)
            try data.encode(to: encoder)
        case .shippingOrdersExpandedListForProviderOperatorsV2(let data):
            try container.encode("shipping.orders.expanded.list_for_provider_operators_v2", forKey: .method)
            try data.encode(to: encoder)
        case .shippingOrdersExpandedSearchByTaskForProviderOperatorsV1(let data):
            try container.encode("shipping.orders.expanded.search_by_task_for_provider_operators_v1", forKey: .method)
            try data.encode(to: encoder)
        case .shippingOrdersExpandedSearchForProviderOperatorsV1(let data):
            try container.encode("shipping.orders.expanded.search_for_provider_operators_v1", forKey: .method)
            try data.encode(to: encoder)
        }
    }

    enum CodingKeys: String, CodingKey, CaseIterable {
        case method
    }
}