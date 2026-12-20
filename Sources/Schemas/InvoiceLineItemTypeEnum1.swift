import Foundation

public enum InvoiceLineItemTypeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case baseRate
    case additionalMileage
    case longDistanceMileage
    case fuel
    case extraStop
    case waitTime
    case attempt
    case pickAndHold
    case stopFee
    case parking
    case tolls
    case additionalFee
    case dispute
    case equipment
    case dangerousGoods
    case specialVehicle
    case afterHours
    case weekend
    case holiday
    case airWaybill
    case insurance
    case offNetworkCarrier
    case obcDayRate
    case obcNightRate
    case flightTicket
    case pieceCount
    case weight
    case revenueShare
    case minimumCharge
    case trackingDeviceLabel
    case trackingDeviceTag
    case trackingDeviceOther
    case tax
    case adjustment
    case other
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.baseRate, .additionalMileage, .longDistanceMileage, .fuel, .extraStop, .waitTime, .attempt, .pickAndHold, .stopFee, .parking, .tolls, .additionalFee, .dispute, .equipment, .dangerousGoods, .specialVehicle, .afterHours, .weekend, .holiday, .airWaybill, .insurance, .offNetworkCarrier, .obcDayRate, .obcNightRate, .flightTicket, .pieceCount, .weight, .revenueShare, .minimumCharge, .trackingDeviceLabel, .trackingDeviceTag, .trackingDeviceOther, .tax, .adjustment, .other]

    public init(rawValue: String) {
        switch rawValue {
        case "base_rate": self = .baseRate
        case "additional_mileage": self = .additionalMileage
        case "long_distance_mileage": self = .longDistanceMileage
        case "fuel": self = .fuel
        case "extra_stop": self = .extraStop
        case "wait_time": self = .waitTime
        case "attempt": self = .attempt
        case "pick_and_hold": self = .pickAndHold
        case "stop_fee": self = .stopFee
        case "parking": self = .parking
        case "tolls": self = .tolls
        case "additional_fee": self = .additionalFee
        case "dispute": self = .dispute
        case "equipment": self = .equipment
        case "dangerous_goods": self = .dangerousGoods
        case "special_vehicle": self = .specialVehicle
        case "after_hours": self = .afterHours
        case "weekend": self = .weekend
        case "holiday": self = .holiday
        case "air_waybill": self = .airWaybill
        case "insurance": self = .insurance
        case "off_network_carrier": self = .offNetworkCarrier
        case "obc_day_rate": self = .obcDayRate
        case "obc_night_rate": self = .obcNightRate
        case "flight_ticket": self = .flightTicket
        case "piece_count": self = .pieceCount
        case "weight": self = .weight
        case "revenue_share": self = .revenueShare
        case "minimum_charge": self = .minimumCharge
        case "tracking_device_label": self = .trackingDeviceLabel
        case "tracking_device_tag": self = .trackingDeviceTag
        case "tracking_device_other": self = .trackingDeviceOther
        case "tax": self = .tax
        case "adjustment": self = .adjustment
        case "other": self = .other
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .baseRate: return "base_rate"
        case .additionalMileage: return "additional_mileage"
        case .longDistanceMileage: return "long_distance_mileage"
        case .fuel: return "fuel"
        case .extraStop: return "extra_stop"
        case .waitTime: return "wait_time"
        case .attempt: return "attempt"
        case .pickAndHold: return "pick_and_hold"
        case .stopFee: return "stop_fee"
        case .parking: return "parking"
        case .tolls: return "tolls"
        case .additionalFee: return "additional_fee"
        case .dispute: return "dispute"
        case .equipment: return "equipment"
        case .dangerousGoods: return "dangerous_goods"
        case .specialVehicle: return "special_vehicle"
        case .afterHours: return "after_hours"
        case .weekend: return "weekend"
        case .holiday: return "holiday"
        case .airWaybill: return "air_waybill"
        case .insurance: return "insurance"
        case .offNetworkCarrier: return "off_network_carrier"
        case .obcDayRate: return "obc_day_rate"
        case .obcNightRate: return "obc_night_rate"
        case .flightTicket: return "flight_ticket"
        case .pieceCount: return "piece_count"
        case .weight: return "weight"
        case .revenueShare: return "revenue_share"
        case .minimumCharge: return "minimum_charge"
        case .trackingDeviceLabel: return "tracking_device_label"
        case .trackingDeviceTag: return "tracking_device_tag"
        case .trackingDeviceOther: return "tracking_device_other"
        case .tax: return "tax"
        case .adjustment: return "adjustment"
        case .other: return "other"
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