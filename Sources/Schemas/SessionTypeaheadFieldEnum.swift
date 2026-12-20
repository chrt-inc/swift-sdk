import Foundation

public enum SessionTypeaheadFieldEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case deviceMacAddress
    case offChrtReferenceId
    case flightNumbers
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.deviceMacAddress, .offChrtReferenceId, .flightNumbers]

    public init(rawValue: String) {
        switch rawValue {
        case "device_mac_address": self = .deviceMacAddress
        case "off_chrt_reference_id": self = .offChrtReferenceId
        case "flight_numbers": self = .flightNumbers
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .deviceMacAddress: return "device_mac_address"
        case .offChrtReferenceId: return "off_chrt_reference_id"
        case .flightNumbers: return "flight_numbers"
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