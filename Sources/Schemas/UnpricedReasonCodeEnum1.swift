import Foundation

public enum UnpricedReasonCodeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case noRateSheet
    case rateSheetNotFound
    case rateSheetNotInEffect
    case ruleNotPricedYet
    case missingStops
    case noLaneRate
    case noLocationRate
    case missingMiles
    case noCargoToMeasure
    case missingMeasurements
    case chargedOnGrossWeight
    case currencyLeftOut
    case noPayableLines
    case noReceivableLinesToShare
    case orderWideChargesLeftOut
    case noFuelSurchargeConfiguration
    case noOnboardCourierServiceDuration
    case alreadyInvoiced
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.noRateSheet, .rateSheetNotFound, .rateSheetNotInEffect, .ruleNotPricedYet, .missingStops, .noLaneRate, .noLocationRate, .missingMiles, .noCargoToMeasure, .missingMeasurements, .chargedOnGrossWeight, .currencyLeftOut, .noPayableLines, .noReceivableLinesToShare, .orderWideChargesLeftOut, .noFuelSurchargeConfiguration, .noOnboardCourierServiceDuration, .alreadyInvoiced]

    public init(rawValue: String) {
        switch rawValue {
        case "no_rate_sheet": self = .noRateSheet
        case "rate_sheet_not_found": self = .rateSheetNotFound
        case "rate_sheet_not_in_effect": self = .rateSheetNotInEffect
        case "rule_not_priced_yet": self = .ruleNotPricedYet
        case "missing_stops": self = .missingStops
        case "no_lane_rate": self = .noLaneRate
        case "no_location_rate": self = .noLocationRate
        case "missing_miles": self = .missingMiles
        case "no_cargo_to_measure": self = .noCargoToMeasure
        case "missing_measurements": self = .missingMeasurements
        case "charged_on_gross_weight": self = .chargedOnGrossWeight
        case "currency_left_out": self = .currencyLeftOut
        case "no_payable_lines": self = .noPayableLines
        case "no_receivable_lines_to_share": self = .noReceivableLinesToShare
        case "order_wide_charges_left_out": self = .orderWideChargesLeftOut
        case "no_fuel_surcharge_configuration": self = .noFuelSurchargeConfiguration
        case "no_onboard_courier_service_duration": self = .noOnboardCourierServiceDuration
        case "already_invoiced": self = .alreadyInvoiced
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .noRateSheet: return "no_rate_sheet"
        case .rateSheetNotFound: return "rate_sheet_not_found"
        case .rateSheetNotInEffect: return "rate_sheet_not_in_effect"
        case .ruleNotPricedYet: return "rule_not_priced_yet"
        case .missingStops: return "missing_stops"
        case .noLaneRate: return "no_lane_rate"
        case .noLocationRate: return "no_location_rate"
        case .missingMiles: return "missing_miles"
        case .noCargoToMeasure: return "no_cargo_to_measure"
        case .missingMeasurements: return "missing_measurements"
        case .chargedOnGrossWeight: return "charged_on_gross_weight"
        case .currencyLeftOut: return "currency_left_out"
        case .noPayableLines: return "no_payable_lines"
        case .noReceivableLinesToShare: return "no_receivable_lines_to_share"
        case .orderWideChargesLeftOut: return "order_wide_charges_left_out"
        case .noFuelSurchargeConfiguration: return "no_fuel_surcharge_configuration"
        case .noOnboardCourierServiceDuration: return "no_onboard_courier_service_duration"
        case .alreadyInvoiced: return "already_invoiced"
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