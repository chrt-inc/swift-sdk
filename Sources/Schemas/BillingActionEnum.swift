import Foundation

public enum BillingActionEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case createSubscriptionCheckoutSession
    case createSubscriptionPortalSession
    case createStripeConnectAccount
    case createStripeConnectOnboardingLink
    case listBillingPeriods
    case createBillingPeriod
    case readBillingPeriod
    case updateBillingPeriod
    case addBillingPeriodTaskGroups
    case removeBillingPeriodTaskGroups
    case closeBillingPeriod
    case deleteBillingPeriod
    case listFuelSurchargeConfigurations
    case createFuelSurchargeConfiguration
    case readFuelSurchargeConfiguration
    case updateFuelSurchargeConfiguration
    case archiveFuelSurchargeConfiguration
    case listPricingZones
    case createPricingZone
    case readPricingZone
    case updatePricingZone
    case archivePricingZone
    case resolveTaxConfiguration
    case listTaxConfigurations
    case createTaxConfiguration
    case readTaxConfiguration
    case updateTaxConfiguration
    case archiveTaxConfiguration
    case listRateSheets
    case listExpandedRateSheets
    case createRateSheet
    case readRateSheet
    case readRateSheetUsage
    case updateRateSheet
    case archiveRateSheet
    case previewRateSheet
    case listRateSheetDefaults
    case setRateSheetDefault
    case deleteRateSheetDefault
    case listInvoices
    case typeaheadInvoices
    case previewInvoice
    case previewInvoiceFromOrders
    case createInvoice
    case createInvoiceFromOrders
    case readInvoice
    case readExpandedInvoice
    case updateInvoice
    case updateInvoicePeriod
    case addInvoiceLineItems
    case removeInvoiceLineItems
    case deleteInvoice
    case approveInvoice
    case voidInvoice
    case listInvoiceLineItems
    case exportInvoiceLineItems
    case createInvoiceLineItemsFromAwbCosts
    case updateInvoiceLineItemsCurrencyConversion
    case updateOrderInvoiceLineItemsCurrencyConversion
    case revertOrderInvoiceLineItemsCurrencyConversion
    case deleteInvoiceLineItems
    case approveInvoiceLineItems
    case updateInvoiceLineItemSource
    case listOrderInvoiceLineItems
    case previewAdHocInvoiceLineItems
    case createAdHocInvoiceLineItems
    case listOrderAirWaybillBillingForCoordinator
    case listExpandedOrderBilling
    case readOrderPricing
    case readOrderBillingEstimate
    case readOrderTaxEstimates
    case refreshOrderPricing
    case setOrderRateSheetSelections
    case setOrderSurcharges
    case setOrderOnboardCourierServiceDurations
    case setOrderAirWaybillBillingSelections
    case listOrderBillingQuotes
    case createOrderBillingQuote
    case readOrderBillingQuote
    case updateOrderBillingQuote
    case acceptOrderBillingQuote
    case withdrawOrderBillingQuote
    case deleteOrderBillingQuote
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.createSubscriptionCheckoutSession, .createSubscriptionPortalSession, .createStripeConnectAccount, .createStripeConnectOnboardingLink, .listBillingPeriods, .createBillingPeriod, .readBillingPeriod, .updateBillingPeriod, .addBillingPeriodTaskGroups, .removeBillingPeriodTaskGroups, .closeBillingPeriod, .deleteBillingPeriod, .listFuelSurchargeConfigurations, .createFuelSurchargeConfiguration, .readFuelSurchargeConfiguration, .updateFuelSurchargeConfiguration, .archiveFuelSurchargeConfiguration, .listPricingZones, .createPricingZone, .readPricingZone, .updatePricingZone, .archivePricingZone, .resolveTaxConfiguration, .listTaxConfigurations, .createTaxConfiguration, .readTaxConfiguration, .updateTaxConfiguration, .archiveTaxConfiguration, .listRateSheets, .listExpandedRateSheets, .createRateSheet, .readRateSheet, .readRateSheetUsage, .updateRateSheet, .archiveRateSheet, .previewRateSheet, .listRateSheetDefaults, .setRateSheetDefault, .deleteRateSheetDefault, .listInvoices, .typeaheadInvoices, .previewInvoice, .previewInvoiceFromOrders, .createInvoice, .createInvoiceFromOrders, .readInvoice, .readExpandedInvoice, .updateInvoice, .updateInvoicePeriod, .addInvoiceLineItems, .removeInvoiceLineItems, .deleteInvoice, .approveInvoice, .voidInvoice, .listInvoiceLineItems, .exportInvoiceLineItems, .createInvoiceLineItemsFromAwbCosts, .updateInvoiceLineItemsCurrencyConversion, .updateOrderInvoiceLineItemsCurrencyConversion, .revertOrderInvoiceLineItemsCurrencyConversion, .deleteInvoiceLineItems, .approveInvoiceLineItems, .updateInvoiceLineItemSource, .listOrderInvoiceLineItems, .previewAdHocInvoiceLineItems, .createAdHocInvoiceLineItems, .listOrderAirWaybillBillingForCoordinator, .listExpandedOrderBilling, .readOrderPricing, .readOrderBillingEstimate, .readOrderTaxEstimates, .refreshOrderPricing, .setOrderRateSheetSelections, .setOrderSurcharges, .setOrderOnboardCourierServiceDurations, .setOrderAirWaybillBillingSelections, .listOrderBillingQuotes, .createOrderBillingQuote, .readOrderBillingQuote, .updateOrderBillingQuote, .acceptOrderBillingQuote, .withdrawOrderBillingQuote, .deleteOrderBillingQuote]

    public init(rawValue: String) {
        switch rawValue {
        case "createSubscriptionCheckoutSession": self = .createSubscriptionCheckoutSession
        case "createSubscriptionPortalSession": self = .createSubscriptionPortalSession
        case "createStripeConnectAccount": self = .createStripeConnectAccount
        case "createStripeConnectOnboardingLink": self = .createStripeConnectOnboardingLink
        case "listBillingPeriods": self = .listBillingPeriods
        case "createBillingPeriod": self = .createBillingPeriod
        case "readBillingPeriod": self = .readBillingPeriod
        case "updateBillingPeriod": self = .updateBillingPeriod
        case "addBillingPeriodTaskGroups": self = .addBillingPeriodTaskGroups
        case "removeBillingPeriodTaskGroups": self = .removeBillingPeriodTaskGroups
        case "closeBillingPeriod": self = .closeBillingPeriod
        case "deleteBillingPeriod": self = .deleteBillingPeriod
        case "listFuelSurchargeConfigurations": self = .listFuelSurchargeConfigurations
        case "createFuelSurchargeConfiguration": self = .createFuelSurchargeConfiguration
        case "readFuelSurchargeConfiguration": self = .readFuelSurchargeConfiguration
        case "updateFuelSurchargeConfiguration": self = .updateFuelSurchargeConfiguration
        case "archiveFuelSurchargeConfiguration": self = .archiveFuelSurchargeConfiguration
        case "listPricingZones": self = .listPricingZones
        case "createPricingZone": self = .createPricingZone
        case "readPricingZone": self = .readPricingZone
        case "updatePricingZone": self = .updatePricingZone
        case "archivePricingZone": self = .archivePricingZone
        case "resolveTaxConfiguration": self = .resolveTaxConfiguration
        case "listTaxConfigurations": self = .listTaxConfigurations
        case "createTaxConfiguration": self = .createTaxConfiguration
        case "readTaxConfiguration": self = .readTaxConfiguration
        case "updateTaxConfiguration": self = .updateTaxConfiguration
        case "archiveTaxConfiguration": self = .archiveTaxConfiguration
        case "listRateSheets": self = .listRateSheets
        case "listExpandedRateSheets": self = .listExpandedRateSheets
        case "createRateSheet": self = .createRateSheet
        case "readRateSheet": self = .readRateSheet
        case "readRateSheetUsage": self = .readRateSheetUsage
        case "updateRateSheet": self = .updateRateSheet
        case "archiveRateSheet": self = .archiveRateSheet
        case "previewRateSheet": self = .previewRateSheet
        case "listRateSheetDefaults": self = .listRateSheetDefaults
        case "setRateSheetDefault": self = .setRateSheetDefault
        case "deleteRateSheetDefault": self = .deleteRateSheetDefault
        case "listInvoices": self = .listInvoices
        case "typeaheadInvoices": self = .typeaheadInvoices
        case "previewInvoice": self = .previewInvoice
        case "previewInvoiceFromOrders": self = .previewInvoiceFromOrders
        case "createInvoice": self = .createInvoice
        case "createInvoiceFromOrders": self = .createInvoiceFromOrders
        case "readInvoice": self = .readInvoice
        case "readExpandedInvoice": self = .readExpandedInvoice
        case "updateInvoice": self = .updateInvoice
        case "updateInvoicePeriod": self = .updateInvoicePeriod
        case "addInvoiceLineItems": self = .addInvoiceLineItems
        case "removeInvoiceLineItems": self = .removeInvoiceLineItems
        case "deleteInvoice": self = .deleteInvoice
        case "approveInvoice": self = .approveInvoice
        case "voidInvoice": self = .voidInvoice
        case "listInvoiceLineItems": self = .listInvoiceLineItems
        case "exportInvoiceLineItems": self = .exportInvoiceLineItems
        case "createInvoiceLineItemsFromAwbCosts": self = .createInvoiceLineItemsFromAwbCosts
        case "updateInvoiceLineItemsCurrencyConversion": self = .updateInvoiceLineItemsCurrencyConversion
        case "updateOrderInvoiceLineItemsCurrencyConversion": self = .updateOrderInvoiceLineItemsCurrencyConversion
        case "revertOrderInvoiceLineItemsCurrencyConversion": self = .revertOrderInvoiceLineItemsCurrencyConversion
        case "deleteInvoiceLineItems": self = .deleteInvoiceLineItems
        case "approveInvoiceLineItems": self = .approveInvoiceLineItems
        case "updateInvoiceLineItemSource": self = .updateInvoiceLineItemSource
        case "listOrderInvoiceLineItems": self = .listOrderInvoiceLineItems
        case "previewAdHocInvoiceLineItems": self = .previewAdHocInvoiceLineItems
        case "createAdHocInvoiceLineItems": self = .createAdHocInvoiceLineItems
        case "listOrderAirWaybillBillingForCoordinator": self = .listOrderAirWaybillBillingForCoordinator
        case "listExpandedOrderBilling": self = .listExpandedOrderBilling
        case "readOrderPricing": self = .readOrderPricing
        case "readOrderBillingEstimate": self = .readOrderBillingEstimate
        case "readOrderTaxEstimates": self = .readOrderTaxEstimates
        case "refreshOrderPricing": self = .refreshOrderPricing
        case "setOrderRateSheetSelections": self = .setOrderRateSheetSelections
        case "setOrderSurcharges": self = .setOrderSurcharges
        case "setOrderOnboardCourierServiceDurations": self = .setOrderOnboardCourierServiceDurations
        case "setOrderAirWaybillBillingSelections": self = .setOrderAirWaybillBillingSelections
        case "listOrderBillingQuotes": self = .listOrderBillingQuotes
        case "createOrderBillingQuote": self = .createOrderBillingQuote
        case "readOrderBillingQuote": self = .readOrderBillingQuote
        case "updateOrderBillingQuote": self = .updateOrderBillingQuote
        case "acceptOrderBillingQuote": self = .acceptOrderBillingQuote
        case "withdrawOrderBillingQuote": self = .withdrawOrderBillingQuote
        case "deleteOrderBillingQuote": self = .deleteOrderBillingQuote
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .createSubscriptionCheckoutSession: return "createSubscriptionCheckoutSession"
        case .createSubscriptionPortalSession: return "createSubscriptionPortalSession"
        case .createStripeConnectAccount: return "createStripeConnectAccount"
        case .createStripeConnectOnboardingLink: return "createStripeConnectOnboardingLink"
        case .listBillingPeriods: return "listBillingPeriods"
        case .createBillingPeriod: return "createBillingPeriod"
        case .readBillingPeriod: return "readBillingPeriod"
        case .updateBillingPeriod: return "updateBillingPeriod"
        case .addBillingPeriodTaskGroups: return "addBillingPeriodTaskGroups"
        case .removeBillingPeriodTaskGroups: return "removeBillingPeriodTaskGroups"
        case .closeBillingPeriod: return "closeBillingPeriod"
        case .deleteBillingPeriod: return "deleteBillingPeriod"
        case .listFuelSurchargeConfigurations: return "listFuelSurchargeConfigurations"
        case .createFuelSurchargeConfiguration: return "createFuelSurchargeConfiguration"
        case .readFuelSurchargeConfiguration: return "readFuelSurchargeConfiguration"
        case .updateFuelSurchargeConfiguration: return "updateFuelSurchargeConfiguration"
        case .archiveFuelSurchargeConfiguration: return "archiveFuelSurchargeConfiguration"
        case .listPricingZones: return "listPricingZones"
        case .createPricingZone: return "createPricingZone"
        case .readPricingZone: return "readPricingZone"
        case .updatePricingZone: return "updatePricingZone"
        case .archivePricingZone: return "archivePricingZone"
        case .resolveTaxConfiguration: return "resolveTaxConfiguration"
        case .listTaxConfigurations: return "listTaxConfigurations"
        case .createTaxConfiguration: return "createTaxConfiguration"
        case .readTaxConfiguration: return "readTaxConfiguration"
        case .updateTaxConfiguration: return "updateTaxConfiguration"
        case .archiveTaxConfiguration: return "archiveTaxConfiguration"
        case .listRateSheets: return "listRateSheets"
        case .listExpandedRateSheets: return "listExpandedRateSheets"
        case .createRateSheet: return "createRateSheet"
        case .readRateSheet: return "readRateSheet"
        case .readRateSheetUsage: return "readRateSheetUsage"
        case .updateRateSheet: return "updateRateSheet"
        case .archiveRateSheet: return "archiveRateSheet"
        case .previewRateSheet: return "previewRateSheet"
        case .listRateSheetDefaults: return "listRateSheetDefaults"
        case .setRateSheetDefault: return "setRateSheetDefault"
        case .deleteRateSheetDefault: return "deleteRateSheetDefault"
        case .listInvoices: return "listInvoices"
        case .typeaheadInvoices: return "typeaheadInvoices"
        case .previewInvoice: return "previewInvoice"
        case .previewInvoiceFromOrders: return "previewInvoiceFromOrders"
        case .createInvoice: return "createInvoice"
        case .createInvoiceFromOrders: return "createInvoiceFromOrders"
        case .readInvoice: return "readInvoice"
        case .readExpandedInvoice: return "readExpandedInvoice"
        case .updateInvoice: return "updateInvoice"
        case .updateInvoicePeriod: return "updateInvoicePeriod"
        case .addInvoiceLineItems: return "addInvoiceLineItems"
        case .removeInvoiceLineItems: return "removeInvoiceLineItems"
        case .deleteInvoice: return "deleteInvoice"
        case .approveInvoice: return "approveInvoice"
        case .voidInvoice: return "voidInvoice"
        case .listInvoiceLineItems: return "listInvoiceLineItems"
        case .exportInvoiceLineItems: return "exportInvoiceLineItems"
        case .createInvoiceLineItemsFromAwbCosts: return "createInvoiceLineItemsFromAwbCosts"
        case .updateInvoiceLineItemsCurrencyConversion: return "updateInvoiceLineItemsCurrencyConversion"
        case .updateOrderInvoiceLineItemsCurrencyConversion: return "updateOrderInvoiceLineItemsCurrencyConversion"
        case .revertOrderInvoiceLineItemsCurrencyConversion: return "revertOrderInvoiceLineItemsCurrencyConversion"
        case .deleteInvoiceLineItems: return "deleteInvoiceLineItems"
        case .approveInvoiceLineItems: return "approveInvoiceLineItems"
        case .updateInvoiceLineItemSource: return "updateInvoiceLineItemSource"
        case .listOrderInvoiceLineItems: return "listOrderInvoiceLineItems"
        case .previewAdHocInvoiceLineItems: return "previewAdHocInvoiceLineItems"
        case .createAdHocInvoiceLineItems: return "createAdHocInvoiceLineItems"
        case .listOrderAirWaybillBillingForCoordinator: return "listOrderAirWaybillBillingForCoordinator"
        case .listExpandedOrderBilling: return "listExpandedOrderBilling"
        case .readOrderPricing: return "readOrderPricing"
        case .readOrderBillingEstimate: return "readOrderBillingEstimate"
        case .readOrderTaxEstimates: return "readOrderTaxEstimates"
        case .refreshOrderPricing: return "refreshOrderPricing"
        case .setOrderRateSheetSelections: return "setOrderRateSheetSelections"
        case .setOrderSurcharges: return "setOrderSurcharges"
        case .setOrderOnboardCourierServiceDurations: return "setOrderOnboardCourierServiceDurations"
        case .setOrderAirWaybillBillingSelections: return "setOrderAirWaybillBillingSelections"
        case .listOrderBillingQuotes: return "listOrderBillingQuotes"
        case .createOrderBillingQuote: return "createOrderBillingQuote"
        case .readOrderBillingQuote: return "readOrderBillingQuote"
        case .updateOrderBillingQuote: return "updateOrderBillingQuote"
        case .acceptOrderBillingQuote: return "acceptOrderBillingQuote"
        case .withdrawOrderBillingQuote: return "withdrawOrderBillingQuote"
        case .deleteOrderBillingQuote: return "deleteOrderBillingQuote"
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