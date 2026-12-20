import Foundation

public enum StopFeeChargeRule1AppliesToTaskActionsItem: Codable, Hashable, Sendable {
    case chrtGroundProviderTaskActionEnum1(ChrtGroundProviderTaskActionEnum1)
    case cargoOnFlightTaskActionEnum1(CargoOnFlightTaskActionEnum1)
    case cargoOnVesselTaskActionEnum1(CargoOnVesselTaskActionEnum1)
    case onboardCourierTaskActionEnum1(OnboardCourierTaskActionEnum1)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(ChrtGroundProviderTaskActionEnum1.self), ChrtGroundProviderTaskActionEnum1.allCases.contains(value) {
            self = .chrtGroundProviderTaskActionEnum1(value)
        } else if let value = try? container.decode(CargoOnFlightTaskActionEnum1.self), CargoOnFlightTaskActionEnum1.allCases.contains(value) {
            self = .cargoOnFlightTaskActionEnum1(value)
        } else if let value = try? container.decode(CargoOnVesselTaskActionEnum1.self), CargoOnVesselTaskActionEnum1.allCases.contains(value) {
            self = .cargoOnVesselTaskActionEnum1(value)
        } else if let value = try? container.decode(OnboardCourierTaskActionEnum1.self), OnboardCourierTaskActionEnum1.allCases.contains(value) {
            self = .onboardCourierTaskActionEnum1(value)
        } else if let value = try? container.decode(ChrtGroundProviderTaskActionEnum1.self) {
            self = .chrtGroundProviderTaskActionEnum1(value)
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
        case .chrtGroundProviderTaskActionEnum1(let value):
            try container.encode(value)
        case .cargoOnFlightTaskActionEnum1(let value):
            try container.encode(value)
        case .cargoOnVesselTaskActionEnum1(let value):
            try container.encode(value)
        case .onboardCourierTaskActionEnum1(let value):
            try container.encode(value)
        }
    }
}