import Foundation

public enum CargoOnFlightBookingExpandedResAllowedActionsItem: Codable, Hashable, Sendable {
    case shippingActionEnum(ShippingActionEnum)
    case authzActionEnum(AuthzActionEnum)
    case chrtGptActionEnum(ChrtGptActionEnum)
    case notificationsActionEnum(NotificationsActionEnum)
    case orgsActionEnum(OrgsActionEnum)
    case listingActionEnum(ListingActionEnum)
    case operationsActionEnum(OperationsActionEnum)
    case trackingActionEnum(TrackingActionEnum)
    case billingActionEnum(BillingActionEnum)
    case integrationsActionEnum(IntegrationsActionEnum)
    case shippingIntegrationsActionEnum(ShippingIntegrationsActionEnum)
    case libraryActionEnum(LibraryActionEnum)
    case usersActionEnum(UsersActionEnum)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(ShippingActionEnum.self), ShippingActionEnum.allCases.contains(value) {
            self = .shippingActionEnum(value)
        } else if let value = try? container.decode(AuthzActionEnum.self), AuthzActionEnum.allCases.contains(value) {
            self = .authzActionEnum(value)
        } else if let value = try? container.decode(ChrtGptActionEnum.self), ChrtGptActionEnum.allCases.contains(value) {
            self = .chrtGptActionEnum(value)
        } else if let value = try? container.decode(NotificationsActionEnum.self), NotificationsActionEnum.allCases.contains(value) {
            self = .notificationsActionEnum(value)
        } else if let value = try? container.decode(OrgsActionEnum.self), OrgsActionEnum.allCases.contains(value) {
            self = .orgsActionEnum(value)
        } else if let value = try? container.decode(ListingActionEnum.self), ListingActionEnum.allCases.contains(value) {
            self = .listingActionEnum(value)
        } else if let value = try? container.decode(OperationsActionEnum.self), OperationsActionEnum.allCases.contains(value) {
            self = .operationsActionEnum(value)
        } else if let value = try? container.decode(TrackingActionEnum.self), TrackingActionEnum.allCases.contains(value) {
            self = .trackingActionEnum(value)
        } else if let value = try? container.decode(BillingActionEnum.self), BillingActionEnum.allCases.contains(value) {
            self = .billingActionEnum(value)
        } else if let value = try? container.decode(IntegrationsActionEnum.self), IntegrationsActionEnum.allCases.contains(value) {
            self = .integrationsActionEnum(value)
        } else if let value = try? container.decode(ShippingIntegrationsActionEnum.self), ShippingIntegrationsActionEnum.allCases.contains(value) {
            self = .shippingIntegrationsActionEnum(value)
        } else if let value = try? container.decode(LibraryActionEnum.self), LibraryActionEnum.allCases.contains(value) {
            self = .libraryActionEnum(value)
        } else if let value = try? container.decode(UsersActionEnum.self), UsersActionEnum.allCases.contains(value) {
            self = .usersActionEnum(value)
        } else if let value = try? container.decode(ShippingActionEnum.self) {
            self = .shippingActionEnum(value)
        } else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Unexpected value."
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        switch self {
        case .shippingActionEnum(let value):
            try container.encode(value)
        case .authzActionEnum(let value):
            try container.encode(value)
        case .chrtGptActionEnum(let value):
            try container.encode(value)
        case .notificationsActionEnum(let value):
            try container.encode(value)
        case .orgsActionEnum(let value):
            try container.encode(value)
        case .listingActionEnum(let value):
            try container.encode(value)
        case .operationsActionEnum(let value):
            try container.encode(value)
        case .trackingActionEnum(let value):
            try container.encode(value)
        case .billingActionEnum(let value):
            try container.encode(value)
        case .integrationsActionEnum(let value):
            try container.encode(value)
        case .shippingIntegrationsActionEnum(let value):
            try container.encode(value)
        case .libraryActionEnum(let value):
            try container.encode(value)
        case .usersActionEnum(let value):
            try container.encode(value)
        }
    }
}