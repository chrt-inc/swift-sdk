import Foundation

public enum PermissionEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case authzReadAccess
    case authzManageRoles
    case authzInviteMembers
    case shippingReadOrders
    case shippingManageOrders
    case shippingRecordTaskProgress
    case shippingCorrectTaskProgress
    case shippingBookCargoOnFlight
    case shippingManageOrderTemplates
    case shippingManageDrivers
    case shippingManageDriverCompliance
    case chrtGptUseChrtGpt
    case notificationsManageNotificationGroups
    case notificationsManageWebhooks
    case orgsManageOrgData
    case orgsManageOrgProfile
    case orgsManageAirCargoSetup
    case orgsManageCompliance
    case listingManageListings
    case operationsReadOperations
    case operationsManageOperations
    case operationsManageDepartments
    case trackingReadTracking
    case trackingManageTracking
    case shippingIntegrationsReadShippingIntegrations
    case shippingIntegrationsManageShippingIntegrations
    case shippingIntegrationsManageCredentials
    case billingReadBilling
    case billingManageBilling
    case billingApproveInvoices
    case billingManageSubscription
    case billingManagePayoutAccount
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.authzReadAccess, .authzManageRoles, .authzInviteMembers, .shippingReadOrders, .shippingManageOrders, .shippingRecordTaskProgress, .shippingCorrectTaskProgress, .shippingBookCargoOnFlight, .shippingManageOrderTemplates, .shippingManageDrivers, .shippingManageDriverCompliance, .chrtGptUseChrtGpt, .notificationsManageNotificationGroups, .notificationsManageWebhooks, .orgsManageOrgData, .orgsManageOrgProfile, .orgsManageAirCargoSetup, .orgsManageCompliance, .listingManageListings, .operationsReadOperations, .operationsManageOperations, .operationsManageDepartments, .trackingReadTracking, .trackingManageTracking, .shippingIntegrationsReadShippingIntegrations, .shippingIntegrationsManageShippingIntegrations, .shippingIntegrationsManageCredentials, .billingReadBilling, .billingManageBilling, .billingApproveInvoices, .billingManageSubscription, .billingManagePayoutAccount]

    public init(rawValue: String) {
        switch rawValue {
        case "authz.readAccess": self = .authzReadAccess
        case "authz.manageRoles": self = .authzManageRoles
        case "authz.inviteMembers": self = .authzInviteMembers
        case "shipping.readOrders": self = .shippingReadOrders
        case "shipping.manageOrders": self = .shippingManageOrders
        case "shipping.recordTaskProgress": self = .shippingRecordTaskProgress
        case "shipping.correctTaskProgress": self = .shippingCorrectTaskProgress
        case "shipping.bookCargoOnFlight": self = .shippingBookCargoOnFlight
        case "shipping.manageOrderTemplates": self = .shippingManageOrderTemplates
        case "shipping.manageDrivers": self = .shippingManageDrivers
        case "shipping.manageDriverCompliance": self = .shippingManageDriverCompliance
        case "chrtGpt.useChrtGpt": self = .chrtGptUseChrtGpt
        case "notifications.manageNotificationGroups": self = .notificationsManageNotificationGroups
        case "notifications.manageWebhooks": self = .notificationsManageWebhooks
        case "orgs.manageOrgData": self = .orgsManageOrgData
        case "orgs.manageOrgProfile": self = .orgsManageOrgProfile
        case "orgs.manageAirCargoSetup": self = .orgsManageAirCargoSetup
        case "orgs.manageCompliance": self = .orgsManageCompliance
        case "listing.manageListings": self = .listingManageListings
        case "operations.readOperations": self = .operationsReadOperations
        case "operations.manageOperations": self = .operationsManageOperations
        case "operations.manageDepartments": self = .operationsManageDepartments
        case "tracking.readTracking": self = .trackingReadTracking
        case "tracking.manageTracking": self = .trackingManageTracking
        case "shippingIntegrations.readShippingIntegrations": self = .shippingIntegrationsReadShippingIntegrations
        case "shippingIntegrations.manageShippingIntegrations": self = .shippingIntegrationsManageShippingIntegrations
        case "shippingIntegrations.manageCredentials": self = .shippingIntegrationsManageCredentials
        case "billing.readBilling": self = .billingReadBilling
        case "billing.manageBilling": self = .billingManageBilling
        case "billing.approveInvoices": self = .billingApproveInvoices
        case "billing.manageSubscription": self = .billingManageSubscription
        case "billing.managePayoutAccount": self = .billingManagePayoutAccount
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .authzReadAccess: return "authz.readAccess"
        case .authzManageRoles: return "authz.manageRoles"
        case .authzInviteMembers: return "authz.inviteMembers"
        case .shippingReadOrders: return "shipping.readOrders"
        case .shippingManageOrders: return "shipping.manageOrders"
        case .shippingRecordTaskProgress: return "shipping.recordTaskProgress"
        case .shippingCorrectTaskProgress: return "shipping.correctTaskProgress"
        case .shippingBookCargoOnFlight: return "shipping.bookCargoOnFlight"
        case .shippingManageOrderTemplates: return "shipping.manageOrderTemplates"
        case .shippingManageDrivers: return "shipping.manageDrivers"
        case .shippingManageDriverCompliance: return "shipping.manageDriverCompliance"
        case .chrtGptUseChrtGpt: return "chrtGpt.useChrtGpt"
        case .notificationsManageNotificationGroups: return "notifications.manageNotificationGroups"
        case .notificationsManageWebhooks: return "notifications.manageWebhooks"
        case .orgsManageOrgData: return "orgs.manageOrgData"
        case .orgsManageOrgProfile: return "orgs.manageOrgProfile"
        case .orgsManageAirCargoSetup: return "orgs.manageAirCargoSetup"
        case .orgsManageCompliance: return "orgs.manageCompliance"
        case .listingManageListings: return "listing.manageListings"
        case .operationsReadOperations: return "operations.readOperations"
        case .operationsManageOperations: return "operations.manageOperations"
        case .operationsManageDepartments: return "operations.manageDepartments"
        case .trackingReadTracking: return "tracking.readTracking"
        case .trackingManageTracking: return "tracking.manageTracking"
        case .shippingIntegrationsReadShippingIntegrations: return "shippingIntegrations.readShippingIntegrations"
        case .shippingIntegrationsManageShippingIntegrations: return "shippingIntegrations.manageShippingIntegrations"
        case .shippingIntegrationsManageCredentials: return "shippingIntegrations.manageCredentials"
        case .billingReadBilling: return "billing.readBilling"
        case .billingManageBilling: return "billing.manageBilling"
        case .billingApproveInvoices: return "billing.approveInvoices"
        case .billingManageSubscription: return "billing.manageSubscription"
        case .billingManagePayoutAccount: return "billing.managePayoutAccount"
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